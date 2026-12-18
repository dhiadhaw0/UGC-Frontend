import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';

import '../helpers/pump_app.dart';

void main() {
  group('InitialsAvatar — photo facultative', () {
    testWidgets('sans photo : les initiales, comme avant', (tester) async {
      await tester.pumpApp(const InitialsAvatar(name: 'Lina Photo'));

      expect(find.text('LP'), findsOneWidget);
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('avec un lien : la photo du serveur', (tester) async {
      await tester.pumpApp(
        const InitialsAvatar(
          name: 'Lina Photo',
          imageUrl: 'https://cdn.test/lina.jpg',
        ),
      );

      final image = tester.widget<Image>(find.byType(Image));
      expect(image.image, isA<NetworkImage>());
      expect((image.image as NetworkImage).url, 'https://cdn.test/lina.jpg');
    });

    testWidgets('lien vide ou illisible : les initiales reviennent', (
      tester,
    ) async {
      await tester.pumpApp(
        const InitialsAvatar(name: 'Lina Photo', imageUrl: ''),
      );
      expect(find.text('LP'), findsOneWidget);

      await tester.pumpApp(
        const InitialsAvatar(
          name: 'Lina Photo',
          imageUrl: 'https://cdn.test/broken.jpg',
        ),
      );
      await tester.pumpAndSettle();

      // Sous flutter test le réseau répond 400 : l'`errorBuilder` prend le relais.
      expect(find.text('LP'), findsOneWidget);
    });
  });
}
