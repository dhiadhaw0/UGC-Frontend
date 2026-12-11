import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/config/app_config.dart';

void main() {
  group('AppConfig.webSocketUri', () {
    test('http devient ws, sur /ws à la racine (pas sous /api/v1)', () {
      const config = AppConfig(
        environment: AppEnvironment.dev,
        apiBaseUrl: 'http://10.0.2.2:8080/api/v1',
      );

      expect(config.webSocketUri.toString(), 'ws://10.0.2.2:8080/ws');
    });

    test('https devient wss', () {
      const config = AppConfig(
        environment: AppEnvironment.prod,
        apiBaseUrl: 'https://api.yougc.example/api/v1',
      );

      expect(config.webSocketUri.toString(), 'wss://api.yougc.example/ws');
    });
  });

  group('AppConfig.serverOrigin', () {
    test('retire le chemin : le client généré ajoute déjà /api/v1', () {
      for (final url in [
        'http://10.0.2.2:8080/api/v1',
        'http://10.0.2.2:8080/',
        'http://10.0.2.2:8080',
      ]) {
        final config = AppConfig(
          environment: AppEnvironment.dev,
          apiBaseUrl: url,
        );
        expect(config.serverOrigin, 'http://10.0.2.2:8080', reason: url);
      }
    });
  });

  group('AppConfig.fromEnvironment', () {
    test('valeurs par défaut sans --dart-define', () {
      final config = AppConfig.fromEnvironment(AppEnvironment.staging);

      expect(config.environment, AppEnvironment.staging);
      expect(config.apiBaseUrl, isNotEmpty);
      expect(config.stripePublishableKey, isEmpty);
    });
  });

  test('seul prod est considéré comme production', () {
    expect(AppEnvironment.prod.isProd, isTrue);
    expect(AppEnvironment.dev.isProd, isFalse);
    expect(AppEnvironment.staging.isProd, isFalse);
  });
}
