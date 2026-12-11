import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';

import '../helpers/pump_app.dart';

void main() {
  group('StatusBadge', () {
    testWidgets('affiche le libellé avec une icône (pas de couleur seule)', (
      tester,
    ) async {
      await tester.pumpApp(
        const StatusBadge(label: 'Confirmé', tone: StatusTone.positive),
      );

      expect(find.text('Confirmé'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
    });

    testWidgets('chaque ton a une icône distincte par défaut', (tester) async {
      final icons = StatusTone.values.map(StatusBadge.defaultIcon).toSet();
      expect(icons.length, StatusTone.values.length);
    });

    testWidgets('accepte une icône personnalisée', (tester) async {
      await tester.pumpApp(
        const StatusBadge(
          label: 'En litige',
          tone: StatusTone.critical,
          icon: Icons.gavel,
        ),
      );

      expect(find.byIcon(Icons.gavel), findsOneWidget);
    });

    testWidgets("expose un libellé d'accessibilité traduit", (tester) async {
      await tester.pumpApp(
        const StatusBadge(label: 'Confirmed', tone: StatusTone.positive),
        locale: const Locale('en'),
      );

      expect(find.bySemanticsLabel('Status: Confirmed'), findsOneWidget);
    });

    testWidgets('fonctionne en thème sombre', (tester) async {
      await tester.pumpApp(
        const StatusBadge(label: 'Livré', tone: StatusTone.attention),
        brightness: Brightness.dark,
      );

      expect(find.text('Livré'), findsOneWidget);
    });
  });
}
