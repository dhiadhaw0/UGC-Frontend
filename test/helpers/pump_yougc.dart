import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/app.dart';
import 'package:yougc/app/router.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/config/app_config.dart';
import 'package:yougc/core/notifications/push_registration.dart';
import 'package:yougc/core/realtime/chat_socket.dart';
import 'package:yougc/core/storage/file_pick_service.dart';
import 'package:yougc/core/storage/secure_store.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/design_system/components/media_widgets.dart';

import 'fakes.dart';

/// Faux backend : réponses par « MÉTHODE /chemin ».
class FakeServer {
  final Map<String, FakeHandler> routes = {};
  final List<RequestOptions> requests = [];

  void on(String route, FakeHandler handler) => routes[route] = handler;

  /// Routes se terminant par `*` : correspondance par préfixe sur
  /// « MÉTHODE URL complète » (stockage sur un autre hôte).
  FakeHandler? _find(RequestOptions r) {
    final exact = routes['${r.method} ${r.path}'];
    if (exact != null) return exact;
    final full = '${r.method} ${r.uri}';
    for (final entry in routes.entries) {
      if (entry.key.endsWith('*') &&
          full.startsWith(entry.key.substring(0, entry.key.length - 1))) {
        return entry.value;
      }
    }
    return null;
  }

  late final FakeAdapter adapter = FakeAdapter((r) {
    requests.add(r);
    final handler = _find(r);
    return handler == null ? problem(404, 'RESOURCE_NOT_FOUND') : handler(r);
  });

  Iterable<RequestOptions> to(String route) =>
      requests.where((r) => '${r.method} ${r.path}' == route);

  /// Corps JSON d'une requête.
  Map<String, dynamic> bodyOf(RequestOptions r) {
    final data = r.data;
    return (data is String ? jsonDecode(data) : data) as Map<String, dynamic>;
  }

  /// Corps JSON de la dernière requête vers [route].
  Map<String, dynamic> lastBody(String route) {
    final data = to(route).last.data;
    return (data is String ? jsonDecode(data) : data) as Map<String, dynamic>;
  }
}

class YouGcHarness {
  new(this.tester, this.server, this.store);

  final WidgetTester tester;
  final FakeServer server;
  final MemorySecureStore store;

  ProviderContainer get container =>
      ProviderScope.containerOf(tester.element(find.byType(YouGcApp)));

  void go(String location) => container.read(routerProvider).go(location);

  Future<void> settle() => tester.pumpAndSettle();

  Future<void> type(String label, String text) async {
    await tester.enterText(find.widgetWithText(TextFormField, label), text);
  }

  Future<void> tapText(String text) async {
    final finder = find.text(text).last;
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }
}

/// Sélecteur de fichiers factice : renvoie [next] au prochain choix.
class FakeFilePicker implements FilePickService {
  List<UploadSource> next = [];
  int calls = 0;

  /// Pièce jointe renvoyée au prochain choix (chat).
  UploadSource? nextAttachment;

  @override
  Future<List<UploadSource>> pickImagesAndVideos({bool multiple = true}) async {
    calls++;
    final result = next;
    next = [];
    return result;
  }

  @override
  Future<List<UploadSource>> pickDeliveryFiles() async {
    calls++;
    final result = next;
    next = [];
    return result;
  }

  @override
  Future<UploadSource?> pickAttachment() async {
    calls++;
    final result = nextAttachment;
    nextAttachment = null;
    return result;
  }
}

/// Démarre l'application complète contre un faux backend.
///
/// Les images distantes sont remplacées par un aplat (pas de réseau, pas de
/// plugin de cache dans les tests).
Future<YouGcHarness> pumpYouGc(
  WidgetTester tester, {
  required FakeServer server,
  Map<String, String>? tokens,
  String language = 'fr',
  FakeFilePicker? picker,
  ChatSocket? chatSocket,
  PushTokenSource? pushSource,
  List<Override> overrides = const [],
}) async {
  tester.view
    ..physicalSize = const Size(800, 2000)
    ..devicePixelRatio = 1;
  tester.platformDispatcher.localesTestValue = [Locale(language)];
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher.clearLocalesTestValue();
  });

  final store = MemorySecureStore(tokens);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        ...overrides,
        appConfigProvider.overrideWithValue(
          const AppConfig(
            environment: AppEnvironment.dev,
            apiBaseUrl: 'http://api.test/api/v1',
          ),
        ),
        secureStoreProvider.overrideWithValue(store),
        httpAdapterProvider.overrideWithValue(server.adapter),
        if (picker != null) filePickServiceProvider.overrideWithValue(picker),
        if (chatSocket != null)
          chatSocketProvider.overrideWithValue(chatSocket),
        if (pushSource != null)
          pushTokenSourceProvider.overrideWithValue(pushSource),
        networkImageBuilderProvider.overrideWithValue(
          (context, url, {fit = BoxFit.cover}) =>
              SizedBox.expand(key: ValueKey('img:$url')),
        ),
      ],
      child: const YouGcApp(),
    ),
  );
  await tester.pumpAndSettle();
  return YouGcHarness(tester, server, store);
}

const storedTokens = {
  'yougc.access_token': 'old-access',
  'yougc.refresh_token': 'old-refresh',
};

/// Backend minimal d'un utilisateur de [role] dont la session se restaure.
FakeServer serverFor(String role, {String verification = 'VERIFIED'}) =>
    FakeServer()
      ..on(
        'POST /api/v1/auth/refresh',
        (_) => jsonResponse(200, tokenJson(role: role, refresh: 'r2')),
      )
      ..on(
        'POST /api/v1/auth/login',
        (_) => jsonResponse(200, tokenJson(role: role)),
      )
      ..on('POST /api/v1/auth/logout', (_) => jsonResponse(204, null))
      // Accueil marque : aucune production par défaut.
      ..on(
        'GET /api/v1/briefs',
        (_) => jsonResponse(200, {
          'content': <Object?>[],
          'page': 0,
          'size': 20,
          'totalElements': 0,
          'totalPages': 0,
        }),
      )
      ..on(
        'GET /api/v1/creators/me',
        (_) => jsonResponse(200, {
          'id': '3f2b6c1e-0000-4000-8000-0000000000aa',
          'verificationStatus': verification,
        }),
      );
