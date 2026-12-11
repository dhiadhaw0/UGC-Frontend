import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/state_views.dart';

import '../helpers/pump_app.dart';

void main() {
  group('LoadingView', () {
    testWidgets('affiche des squelettes et annonce le chargement', (
      tester,
    ) async {
      await tester.pumpApp(const LoadingView(rows: 3));

      expect(find.byType(SkeletonBox), findsWidgets);
      expect(find.bySemanticsLabel('Chargement en cours'), findsOneWidget);
    });
  });

  group('EmptyView', () {
    testWidgets('message par défaut et action facultative', (tester) async {
      var tapped = false;
      await tester.pumpApp(
        EmptyView(actionLabel: 'Créer un brief', onAction: () => tapped = true),
      );

      expect(find.text('Rien à afficher pour le moment'), findsOneWidget);
      await tester.tap(find.text('Créer un brief'));
      expect(tapped, isTrue);
    });

    testWidgets('sans action : pas de bouton', (tester) async {
      await tester.pumpApp(const EmptyView(title: 'Aucun booking'));

      expect(find.text('Aucun booking'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);
    });
  });

  group('ErrorView', () {
    testWidgets('bouton « Réessayer » appelle onRetry', (tester) async {
      var retries = 0;
      await tester.pumpApp(ErrorView(onRetry: () => retries++));

      expect(find.text('Une erreur est survenue'), findsOneWidget);
      await tester.tap(find.text('Réessayer'));
      expect(retries, 1);
    });

    testWidgets('affiche le message fourni, traduit en anglais', (
      tester,
    ) async {
      await tester.pumpApp(
        const ErrorView(message: 'Payment unavailable'),
        locale: const Locale('en'),
      );

      expect(find.text('Something went wrong'), findsOneWidget);
      expect(find.text('Payment unavailable'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
    });
  });

  group('OfflineView', () {
    testWidgets('explique la lecture seule et propose de réessayer', (
      tester,
    ) async {
      var retries = 0;
      await tester.pumpApp(OfflineView(onRetry: () => retries++));

      expect(find.text('Vous êtes hors ligne'), findsOneWidget);
      await tester.tap(find.text('Réessayer'));
      expect(retries, 1);
    });
  });

  group('AsyncValueView', () {
    Widget build(AsyncValue<List<int>> value, {VoidCallback? onRetry}) {
      return AsyncValueView<List<int>>(
        value: value,
        onRetry: onRetry,
        isEmpty: (d) => d.isEmpty,
        data: (d) => Text('données : ${d.length}'),
      );
    }

    testWidgets('chargement', (tester) async {
      await tester.pumpApp(build(const AsyncLoading()));
      expect(find.byType(LoadingView), findsOneWidget);
    });

    testWidgets('erreur avec réessayer', (tester) async {
      var retries = 0;
      await tester.pumpApp(
        build(
          AsyncError(Exception('x'), StackTrace.empty),
          onRetry: () => retries++,
        ),
      );

      expect(find.byType(ErrorView), findsOneWidget);
      await tester.tap(find.text('Réessayer'));
      expect(retries, 1);
    });

    testWidgets('vide', (tester) async {
      await tester.pumpApp(build(const AsyncData(<int>[])));
      expect(find.byType(EmptyView), findsOneWidget);
    });

    testWidgets('données', (tester) async {
      await tester.pumpApp(build(const AsyncData([1, 2, 3])));
      expect(find.text('données : 3'), findsOneWidget);
    });

    testWidgets('pendant un rafraîchissement, les données restent visibles', (
      tester,
    ) async {
      var calls = 0;
      final pending = Completer<List<int>>();
      final provider = FutureProvider<List<int>>((ref) {
        calls++;
        return calls == 1 ? Future.value([1, 2]) : pending.future;
      });

      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpApp(
        UncontrolledProviderScope(
          container: container,
          child: Consumer(
            builder: (context, ref, _) => build(ref.watch(provider)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('données : 2'), findsOneWidget);

      // Rafraîchissement en cours (la 2e lecture n'a pas encore répondu).
      container.invalidate(provider);
      await tester.pump();

      expect(find.text('données : 2'), findsOneWidget);
      expect(find.byType(LoadingView), findsNothing);

      pending.complete([1, 2, 3]);
      await tester.pumpAndSettle();
      expect(find.text('données : 3'), findsOneWidget);
    });
  });
}
