import 'dart:async';

import 'package:dio/dio.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/features/matching/application/creator_search_controller.dart';
import 'package:yougc/features/matching/domain/creator_filters.dart';
import 'package:yougc_api/yougc_api.dart';

import '../../helpers/fakes.dart';
import '../../helpers/pump_yougc.dart';

Map<String, Object?> _creator(int n) => {
  'id': 'c$n',
  'displayName': 'Créateur $n',
  'primaryRole': 'PHOTOGRAPHER',
  'available': true,
  'ratingCount': 0,
};

/// Faux `GET /creators` : `total` créateurs répartis en pages de 20.
FakeHandler _creatorsApi({
  required int total,
  List<RequestOptions>? log,
  FutureOr<void> Function(int page)? beforeAnswer,
}) {
  return (r) async {
    log?.add(r);
    final page = r.queryParameters['page'] as int? ?? 0;
    final size = r.queryParameters['size'] as int? ?? 20;
    await beforeAnswer?.call(page);
    final from = page * size;
    final to = (from + size).clamp(0, total);
    return jsonResponse(200, {
      'content': [for (var i = from; i < to; i++) _creator(i)],
      'page': page,
      'size': size,
      'totalElements': total,
      'totalPages': (total / size).ceil(),
    });
  };
}

ProviderContainer _container(FakeServer server) {
  // Garde le contrôleur vivant (il est autoDispose).
  return fakeContainer(adapter: server.adapter)
    ..listen(creatorSearchControllerProvider, (_, _) {});
}

Future<Paged<CreatorSummaryView>> _first(ProviderContainer c) =>
    c.read(creatorSearchControllerProvider.future);

void main() {
  tearDown(disposeContainers);

  test('première page : 20 résultats, total et pages connus', () async {
    final server = FakeServer()
      ..on('GET /api/v1/creators', _creatorsApi(total: 45));
    final c = _container(server);

    final page = await _first(c);

    expect(page.items, hasLength(20));
    expect(page.totalElements, 45);
    expect(page.totalPages, 3);
    expect(page.hasMore, isTrue);
    expect(page.items.first.displayName, 'Créateur 0');
  });

  test('tri par défaut envoyé au serveur : note décroissante', () async {
    final log = <RequestOptions>[];
    final server = FakeServer()
      ..on('GET /api/v1/creators', _creatorsApi(total: 5, log: log));
    final c = _container(server);

    await _first(c);

    expect(log.single.queryParameters['sort'], ['ratingAvg,desc']);
    expect(log.single.queryParameters['page'], 0);
    expect(log.single.queryParameters['size'], 20);
  });

  test(
    "fetchMore ajoute la page suivante puis s'arrête à la dernière",
    () async {
      final server = FakeServer()
        ..on('GET /api/v1/creators', _creatorsApi(total: 45));
      final c = _container(server);
      await _first(c);
      final notifier = c.read(creatorSearchControllerProvider.notifier);

      await notifier.fetchMore();
      var page = c.read(creatorSearchControllerProvider).requireValue;
      expect(page.items, hasLength(40));
      expect(page.page, 1);
      expect(page.hasMore, isTrue);

      await notifier.fetchMore();
      page = c.read(creatorSearchControllerProvider).requireValue;
      expect(page.items, hasLength(45));
      expect(page.hasMore, isFalse);

      final calls = server.to('GET /api/v1/creators').length;
      await notifier.fetchMore(); // plus de page : sans effet
      expect(server.to('GET /api/v1/creators'), hasLength(calls));
    },
  );

  test(
    "pas d'appels en double si fetchMore est déclenché plusieurs fois",
    () async {
      final gate = Completer<void>();
      final server = FakeServer()
        ..on(
          'GET /api/v1/creators',
          _creatorsApi(
            total: 100,
            beforeAnswer: (page) => page == 1 ? gate.future : null,
          ),
        );
      final c = _container(server);
      await _first(c);
      final notifier = c.read(creatorSearchControllerProvider.notifier);

      final a = notifier.fetchMore();
      final b = notifier.fetchMore(); // défilement qui rebondit
      final d = notifier.fetchMore();
      await Future<void>.delayed(Duration.zero);
      expect(
        c.read(creatorSearchControllerProvider).requireValue.isLoadingMore,
        isTrue,
      );
      gate.complete();
      await Future.wait([a, b, d]);

      expect(
        server
            .to('GET /api/v1/creators')
            .where((r) => r.queryParameters['page'] == 1),
        hasLength(1),
      );
      expect(
        c.read(creatorSearchControllerProvider).requireValue.items,
        hasLength(40),
      );
    },
  );

  test(
    'échec de la page suivante : la liste reste, « Réessayer » possible',
    () async {
      var failNext = false;
      final server = FakeServer()
        ..on('GET /api/v1/creators', (r) {
          if (failNext && r.queryParameters['page'] == 1) {
            throw const ApiFailure.network().asDio();
          }
          return _creatorsApi(total: 45)(r);
        });
      final c = _container(server);
      await _first(c);
      final notifier = c.read(creatorSearchControllerProvider.notifier);

      failNext = true;
      await notifier.fetchMore();
      var page = c.read(creatorSearchControllerProvider).requireValue;
      expect(page.items, hasLength(20), reason: 'liste conservée');
      expect(page.loadMoreFailure?.isNetwork, isTrue);
      expect(page.isLoadingMore, isFalse);

      failNext = false;
      await notifier.fetchMore();
      page = c.read(creatorSearchControllerProvider).requireValue;
      expect(page.items, hasLength(40));
      expect(page.loadMoreFailure, isNull);
    },
  );

  test('échec de la première page : erreur (état « Réessayer »)', () async {
    final server = FakeServer()
      ..on('GET /api/v1/creators', (_) => problem(500, 'INTERNAL_ERROR'));
    final c = _container(server);

    await expectLater(_first(c), throwsA(isA<ApiFailure>()));
    expect(c.read(creatorSearchControllerProvider).hasError, isTrue);
  });

  test("aucun résultat : liste vide, pas d'autre page", () async {
    final server = FakeServer()
      ..on('GET /api/v1/creators', _creatorsApi(total: 0));
    final c = _container(server);

    final page = await _first(c);

    expect(page.items, isEmpty);
    expect(page.hasMore, isFalse);
  });

  test("un doublon renvoyé par le serveur n'apparaît qu'une fois", () async {
    final server = FakeServer()
      ..on('GET /api/v1/creators', (r) {
        final page = r.queryParameters['page'] as int? ?? 0;
        // La page 1 répète le dernier élément de la page 0 (données bougées).
        final ids = page == 0 ? [0, 1, 2] : [2, 3, 4];
        return jsonResponse(200, {
          'content': [for (final i in ids) _creator(i)],
          'page': page,
          'size': 3,
          'totalElements': 5,
          'totalPages': 2,
        });
      });
    final c = _container(server);
    await _first(c);

    await c.read(creatorSearchControllerProvider.notifier).fetchMore();

    final ids = c
        .read(creatorSearchControllerProvider)
        .requireValue
        .items
        .map((e) => e.id);
    expect(ids, ['c0', 'c1', 'c2', 'c3', 'c4']);
  });

  group('filtres', () {
    test('tous les critères sont transmis au serveur', () async {
      final log = <RequestOptions>[];
      final server = FakeServer()
        ..on('GET /api/v1/creators', _creatorsApi(total: 5, log: log));
      final c = _container(server);
      await _first(c);

      c
          .read(creatorFiltersProvider.notifier)
          .set(
            CreatorFilters(
              query: '  Léa  ',
              role: CreativeRole.VIDEOGRAPHER,
              country: 'FR',
              budgetTier: BudgetTier.PREMIUM,
              minRate: 100,
              maxRate: 450.5,
              availableOnly: true,
              availableFrom: DateTime(2027, 3, 5),
              availableTo: DateTime(2027, 3, 25),
              sort: CreatorSort.rateAscending,
            ),
          );
      await _first(c);

      final q = log.last.queryParameters;
      expect(q['role'], CreativeRole.VIDEOGRAPHER);
      expect(q['country'], 'FR');
      expect(q['budgetTier'], BudgetTier.PREMIUM);
      expect(q['minRate'], 100);
      expect(q['maxRate'], 450.5);
      expect(q['available'], true);
      expect(q['q'], 'Léa', reason: 'espaces retirés');
      expect(q['sort'], ['rateMin,asc']);
      expect(q['page'], 0);
      // Les dates partent au format du backend (yyyy-MM-dd), via l'intercepteur.
      expect(log.last.uri.queryParameters['availableFrom'], '2027-03-05');
      expect(log.last.uri.queryParameters['availableTo'], '2027-03-25');
    });

    test('critères vides non envoyés', () async {
      final log = <RequestOptions>[];
      final server = FakeServer()
        ..on('GET /api/v1/creators', _creatorsApi(total: 5, log: log));
      final c = _container(server);

      await _first(c);

      final q = log.single.queryParameters;
      for (final key in [
        'role',
        'country',
        'budgetTier',
        'minRate',
        'maxRate',
        'available',
        'availableFrom',
        'q',
      ]) {
        expect(q.containsKey(key), isFalse, reason: key);
      }
    });

    test(
      'changer de filtre repart de la page 0 et remplace les résultats',
      () async {
        final server = FakeServer()
          ..on('GET /api/v1/creators', (r) {
            final role = r.queryParameters['role'];
            final total = role == null ? 45 : 3;
            return _creatorsApi(total: total)(r);
          });
        final c = _container(server);
        await _first(c);
        await c.read(creatorSearchControllerProvider.notifier).fetchMore();
        expect(
          c.read(creatorSearchControllerProvider).requireValue.items,
          hasLength(40),
        );

        c
            .read(creatorFiltersProvider.notifier)
            .set(const CreatorFilters(role: CreativeRole.MODEL));
        final page = await _first(c);

        expect(page.items, hasLength(3));
        expect(page.page, 0);
        expect(page.hasMore, isFalse);
      },
    );

    test("une page tardive d'anciens critères est ignorée", () async {
      final gate = Completer<void>();
      final server = FakeServer()
        ..on('GET /api/v1/creators', (r) async {
          if (r.queryParameters['page'] == 1) await gate.future;
          final modelOnly = r.queryParameters['role'] != null;
          return await _creatorsApi(total: modelOnly ? 2 : 100)(r);
        });
      final c = _container(server);
      await _first(c);
      final notifier = c.read(creatorSearchControllerProvider.notifier);

      final late = notifier
          .fetchMore(); // page 1 des anciens critères, en attente
      await Future<void>.delayed(Duration.zero);
      c
          .read(creatorFiltersProvider.notifier)
          .set(const CreatorFilters(role: CreativeRole.MODEL));
      await _first(c);
      gate.complete();
      await late;

      final page = c.read(creatorSearchControllerProvider).requireValue;
      expect(
        page.items,
        hasLength(2),
        reason: 'résultats des nouveaux critères',
      );
    });

    test(
      'activeCount compte les filtres actifs (pas la recherche ni le tri)',
      () {
        expect(const CreatorFilters().activeCount, 0);
        expect(
          const CreatorFilters(
            query: 'x',
            sort: CreatorSort.rateDescending,
          ).activeCount,
          0,
        );
        expect(
          CreatorFilters(
            role: CreativeRole.MODEL,
            country: 'FR',
            availableOnly: true,
            availableFrom: DateTime(2027),
            availableTo: DateTime(2027, 2),
          ).activeCount,
          4,
          reason: 'rôle, pays, disponibles, dates (une seule fois)',
        );
      },
    );

    test('reset garde la recherche texte', () async {
      final server = FakeServer()
        ..on('GET /api/v1/creators', _creatorsApi(total: 3));
      final c = _container(server);
      c.read(creatorFiltersProvider.notifier)
        ..set(const CreatorFilters(query: 'Léa', role: CreativeRole.MODEL))
        ..reset();

      final filters = c.read(creatorFiltersProvider);
      expect(filters.query, 'Léa');
      expect(filters.role, isNull);
    });
  });
}
