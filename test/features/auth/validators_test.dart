import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/forms/validators.dart';

void main() {
  group('email', () {
    test('accepte une adresse valide', () {
      expect(FormValidators.email('a@b.co'), isNull);
      expect(FormValidators.email('  marque.test@exemple.fr  '), isNull);
    });
    test('refuse vide et invalide', () {
      expect(FormValidators.email(''), FieldIssue.required);
      expect(FormValidators.email(null), FieldIssue.required);
      expect(FormValidators.email('sans-arobase'), FieldIssue.emailInvalid);
      expect(FormValidators.email('a@b'), FieldIssue.emailInvalid);
      expect(FormValidators.email('a b@c.de'), FieldIssue.emailInvalid);
    });
    test('refuse plus de 320 caractères', () {
      expect(
        FormValidators.email('${'a' * 320}@b.co'),
        FieldIssue.emailInvalid,
      );
    });
  });

  group('mot de passe (règle du backend : 8-72, une lettre, un chiffre)', () {
    test('accepte', () {
      expect(FormValidators.newPassword('abcdefg1'), isNull);
      expect(FormValidators.newPassword('Motdepasse2026!'), isNull);
      expect(FormValidators.newPassword('${'a' * 71}1'), isNull);
    });
    test('refuse', () {
      expect(FormValidators.newPassword(''), FieldIssue.required);
      expect(
        FormValidators.newPassword('abc1'),
        FieldIssue.passwordRule,
      ); // court
      expect(
        FormValidators.newPassword('abcdefgh'),
        FieldIssue.passwordRule,
      ); // sans chiffre
      expect(
        FormValidators.newPassword('12345678'),
        FieldIssue.passwordRule,
      ); // sans lettre
      expect(
        FormValidators.newPassword('${'a' * 72}1'),
        FieldIssue.passwordRule,
      ); // 73
    });
    test('connexion : seulement non vide', () {
      expect(FormValidators.existingPassword('x'), isNull);
      expect(FormValidators.existingPassword(''), FieldIssue.required);
    });
    test('confirmation', () {
      expect(FormValidators.confirmation('abc12345', 'abc12345'), isNull);
      expect(
        FormValidators.confirmation('autre1234', 'abc12345'),
        FieldIssue.passwordMismatch,
      );
      expect(FormValidators.confirmation('', 'abc12345'), FieldIssue.required);
    });
  });

  group('champs facultatifs et texte', () {
    test('téléphone', () {
      expect(FormValidators.optionalPhone(''), isNull);
      expect(FormValidators.optionalPhone('+33 6 12 34 56 78'), isNull);
      expect(FormValidators.optionalPhone('06.12-34 (56)'), isNull);
      expect(FormValidators.optionalPhone('abc'), FieldIssue.phoneInvalid);
      expect(FormValidators.optionalPhone('1' * 31), FieldIssue.phoneInvalid);
    });
    test('texte obligatoire', () {
      expect(FormValidators.requiredText('  '), FieldIssue.required);
      expect(FormValidators.requiredText('Acme'), isNull);
      expect(FormValidators.requiredText('x' * 201), FieldIssue.tooLong);
    });
    test('texte facultatif', () {
      expect(FormValidators.optionalText(null), isNull);
      expect(FormValidators.optionalText('x' * 101), FieldIssue.tooLong);
    });
  });
}
