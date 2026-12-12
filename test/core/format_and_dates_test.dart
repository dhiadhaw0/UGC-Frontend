import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:yougc/core/api/date_query_interceptor.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc_api/yougc_api.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr');
    await initializeDateFormatting('en');
  });

  group('formatMoney', () {
    // Les espaces insécables (U+00A0 / U+202F) varient selon la version d'intl :
    // on les normalise pour comparer.
    String norm(String s) => s.replaceAll(RegExp('[  ]'), ' ');

    test('français : deux décimales, devise après le montant', () {
      expect(norm(formatMoney(1234.5, currency: 'EUR')), '1 234,50 €');
      expect(norm(formatMoney(0, currency: 'EUR')), '0,00 €');
      expect(norm(formatMoney(12, currency: 'EUR')), '12,00 €');
    });

    test('anglais', () {
      expect(formatMoney(1234.5, currency: 'EUR', locale: 'en'), '€1,234.50');
      expect(formatMoney(99, currency: 'USD', locale: 'en'), r'$99.00');
    });

    test('devise absente ou invalide : euro par défaut', () {
      expect(norm(formatMoney(10)), '10,00 €');
      expect(norm(formatMoney(10, currency: 'X')), '10,00 €');
    });

    test('la devise vient du backend (minuscules acceptées)', () {
      expect(formatMoney(5, currency: 'usd', locale: 'en'), r'$5.00');
    });

    test('dinar tunisien : trois décimales (millimes), rien d’arrondi', () {
      expect(currencyDecimals('TND'), 3);
      expect(currencyDecimals('tnd'), 3);
      expect(currencyDecimals('EUR'), 2);
      expect(currencyDecimals(null), 2);
      expect(norm(formatMoney(12.345, currency: 'TND')), contains('12,345'));
      expect(norm(formatMoney(1234.5, currency: 'TND')), contains('1 234,500'));
      expect(
        formatMoney(12.345, currency: 'TND', locale: 'en'),
        contains('12.345'),
      );
    });

    test('champ de saisie : toutes les décimales utiles, au moins deux', () {
      expect(moneyInputText(null), '');
      expect(moneyInputText(12), '12.00');
      expect(moneyInputText(12.34), '12.34');
      expect(moneyInputText(12.5), '12.50');
      expect(moneyInputText(12.345), '12.345');
      expect(moneyInputText(0.005), '0.005');
    });

    test('fourchette', () {
      expect(
        norm(formatMoneyRange(100, 250.5, currency: 'EUR')!),
        '100,00 € – 250,50 €',
      );
      expect(norm(formatMoneyRange(100, null, currency: 'EUR')!), '100,00 €');
      expect(norm(formatMoneyRange(null, 80, currency: 'EUR')!), '80,00 €');
      expect(formatMoneyRange(null, null), isNull);
    });
  });

  group('DateQueryInterceptor', () {
    test('formate les dates en yyyy-MM-dd', () {
      expect(formatIsoDate(DateTime(2027, 3, 5)), '2027-03-05');
      expect(formatIsoDate(DateTime(2027, 12, 31, 23, 59)), '2027-12-31');
      expect(formatIsoDate(DateTime(99, 1, 2)), '0099-01-02');
    });

    test('remplace les DateTime de la requête, laisse le reste', () {
      final options = RequestOptions(
        path: '/x',
        queryParameters: {
          'availableFrom': DateTime(2027, 3, 15, 14, 30),
          'q': 'Léa',
          'page': 2,
        },
      );

      DateQueryInterceptor().onRequest(options, _Passthrough());

      expect(options.queryParameters['availableFrom'], '2027-03-15');
      expect(options.queryParameters['q'], 'Léa');
      expect(options.queryParameters['page'], 2);
    });
  });

  group('dates du corps JSON (client généré)', () {
    test('une période est envoyée en ISO local à minuit', () {
      final json = AvailabilityEntry(
        startDate: DateTime(2027, 3, 5),
        endDate: DateTime(2027, 3, 25),
        kind: AvailabilityKind.BLOCKED,
      ).toJson();

      // Le backend (Jackson, LocalDate) accepte `yyyy-MM-ddT00:00:00.000` sans
      // « Z ». Un DateTime en UTC ajouterait « Z » : on n'en fabrique jamais.
      expect(json['startDate'], '2027-03-05T00:00:00.000');
      expect(json['endDate'], '2027-03-25T00:00:00.000');
      expect(json['kind'], 'BLOCKED');
      expect((json['startDate']! as String).endsWith('Z'), isFalse);
    });

    test('une date du serveur (yyyy-MM-dd) se relit en date locale', () {
      final view = AvailabilityView.fromJson({
        'startDate': '2027-03-05',
        'endDate': '2027-03-25',
        'kind': 'AVAILABLE',
      });

      expect(view.startDate, DateTime(2027, 3, 5));
      expect(view.kind, AvailabilityKind.AVAILABLE);
    });
  });
}

class _Passthrough extends RequestInterceptorHandler {
  @override
  void next(RequestOptions requestOptions) {}
}
