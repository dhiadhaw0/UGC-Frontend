import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_text_field.dart';

import '../helpers/pump_app.dart';

void main() {
  group('AppTextField', () {
    testWidgets('affiche le libellé et transmet la saisie', (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpApp(
        AppTextField(label: 'E-mail', controller: controller),
      );

      expect(find.text('E-mail'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), 'a@b.co');
      expect(controller.text, 'a@b.co');
    });

    testWidgets("affiche l'erreur venue du serveur sous le champ", (
      tester,
    ) async {
      await tester.pumpApp(
        const AppTextField(label: 'E-mail', errorText: 'Adresse déjà utilisée'),
      );

      expect(find.text('Adresse déjà utilisée'), findsOneWidget);
    });

    testWidgets('exécute la validation locale', (tester) async {
      final formKey = GlobalKey<FormState>();
      await tester.pumpApp(
        Form(
          key: formKey,
          child: AppTextField(
            label: 'Nom',
            validator: (v) => (v == null || v.isEmpty) ? 'Obligatoire' : null,
          ),
        ),
      );

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Obligatoire'), findsOneWidget);
    });

    testWidgets('masque la saisie pour un mot de passe', (tester) async {
      await tester.pumpApp(
        const AppTextField(label: 'Mot de passe', obscureText: true),
      );

      final field = tester.widget<EditableText>(find.byType(EditableText));
      expect(field.obscureText, isTrue);
    });
  });
}
