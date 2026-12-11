import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';

import '../helpers/pump_app.dart';

void main() {
  group('AppButton', () {
    testWidgets('affiche son libellé et réagit au toucher', (tester) async {
      var taps = 0;
      await tester.pumpApp(AppButton(label: 'Payer', onPressed: () => taps++));

      expect(find.text('Payer'), findsOneWidget);
      await tester.tap(find.text('Payer'));
      expect(taps, 1);
    });

    testWidgets('chargement : désactivé, donc pas de double clic', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpApp(
        AppButton(label: 'Payer', isLoading: true, onPressed: () => taps++),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(FilledButton), warnIfMissed: false);
      expect(taps, 0);
    });

    testWidgets('onPressed nul : bouton désactivé', (tester) async {
      await tester.pumpApp(const AppButton(label: 'Valider', onPressed: null));

      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('chaque variante produit le bon type de bouton', (
      tester,
    ) async {
      for (final entry in {
        AppButtonVariant.primary: FilledButton,
        AppButtonVariant.secondary: OutlinedButton,
        AppButtonVariant.destructive: FilledButton,
        AppButtonVariant.text: TextButton,
      }.entries) {
        await tester.pumpApp(
          AppButton(label: 'Action', variant: entry.key, onPressed: () {}),
        );
        expect(
          find.byType(entry.value),
          findsOneWidget,
          reason: '${entry.key}',
        );
      }
    });

    testWidgets("cible tactile d'au moins 48 px", (tester) async {
      await tester.pumpApp(
        Center(
          child: AppButton(label: 'OK', onPressed: () {}),
        ),
      );

      final size = tester.getSize(find.byType(FilledButton));
      expect(size.height, greaterThanOrEqualTo(48));
      expect(size.width, greaterThanOrEqualTo(48));
    });

    testWidgets("l'état de chargement est annoncé en anglais aussi", (
      tester,
    ) async {
      await tester.pumpApp(
        AppButton(label: 'Pay', isLoading: true, onPressed: () {}),
        locale: const Locale('en'),
      );

      expect(find.bySemanticsLabel(RegExp('Loading')), findsOneWidget);
    });
  });
}
