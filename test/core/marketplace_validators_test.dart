import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/forms/validators.dart';

void main() {
  group('montant obligatoire (bornes du backend)', () {
    test('vide : obligatoire', () {
      expect(FormValidators.requiredMoney(''), FieldIssue.required);
      expect(FormValidators.requiredMoney(null), FieldIssue.required);
    });

    test('zéro, négatif, texte et trop grand : invalides', () {
      for (final bad in ['0', '0,00', '0,001', '-5', 'abc', '10000000']) {
        expect(
          FormValidators.requiredMoney(bad),
          FieldIssue.numberInvalid,
          reason: bad,
        );
      }
    });

    test('virgule ou point, deux décimales : acceptés', () {
      for (final good in ['0,01', '12', '12,5', '12.50', '9999999,99']) {
        expect(FormValidators.requiredMoney(good), isNull, reason: good);
      }
    });

    test('facultatif : vide accepté, sinon mêmes bornes', () {
      expect(FormValidators.optionalPositiveMoney(''), isNull);
      expect(
        FormValidators.optionalPositiveMoney('0'),
        FieldIssue.numberInvalid,
      );
      expect(FormValidators.optionalPositiveMoney('300'), isNull);
    });
  });

  group('entier obligatoire', () {
    test('bornes par défaut 1 à 365', () {
      expect(FormValidators.requiredInt(''), FieldIssue.required);
      expect(FormValidators.requiredInt('0'), FieldIssue.numberInvalid);
      expect(FormValidators.requiredInt('366'), FieldIssue.numberInvalid);
      expect(FormValidators.requiredInt('2,5'), FieldIssue.numberInvalid);
      expect(FormValidators.requiredInt('1'), isNull);
      expect(FormValidators.requiredInt('365'), isNull);
    });

    test('bornes personnalisées (révisions 0 à 10, validité 1 à 30)', () {
      expect(FormValidators.requiredInt('0', min: 0, max: 10), isNull);
      expect(
        FormValidators.requiredInt('11', min: 0, max: 10),
        FieldIssue.numberInvalid,
      );
      expect(
        FormValidators.requiredInt('31', max: 30),
        FieldIssue.numberInvalid,
      );
    });
  });
}
