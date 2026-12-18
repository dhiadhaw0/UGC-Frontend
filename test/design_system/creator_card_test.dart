import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/creator_card.dart';

import '../helpers/pump_app.dart';

CreatorCard _card({String? imageUrl, String? imageAsset}) => CreatorCard(
  name: 'Lina Photo',
  semanticLabel: 'Lina Photo',
  onTap: () {},
  imageUrl: imageUrl,
  imageAsset: imageAsset,
);

List<ImageProvider> _providers(WidgetTester tester) => [
  for (final image in tester.widgetList<Image>(find.byType(Image))) image.image,
];

void main() {
  group('CreatorCard — photo', () {
    testWidgets('la couverture du créateur prime sur la photo du métier', (
      tester,
    ) async {
      await tester.pumpApp(
        SizedBox(
          width: 200,
          child: _card(
            imageUrl: 'https://cdn.test/cover.jpg',
            imageAsset: 'assets/images/portrait.jpg',
          ),
        ),
      );

      final providers = _providers(tester);
      expect(providers, hasLength(1));
      expect(providers.single, isA<NetworkImage>());
      expect(
        (providers.single as NetworkImage).url,
        'https://cdn.test/cover.jpg',
      );
    });

    testWidgets('sans couverture : la photo du métier, comme avant', (
      tester,
    ) async {
      await tester.pumpApp(
        SizedBox(
          width: 200,
          child: _card(imageAsset: 'assets/images/portrait.jpg'),
        ),
      );

      final providers = _providers(tester);
      expect(providers, hasLength(1));
      expect(providers.single, isA<AssetImage>());
    });

    testWidgets('couverture vide : traitée comme absente', (tester) async {
      await tester.pumpApp(
        SizedBox(
          width: 200,
          child: _card(imageUrl: '', imageAsset: 'assets/images/portrait.jpg'),
        ),
      );

      expect(_providers(tester).single, isA<AssetImage>());
    });

    testWidgets('couverture illisible : repli sur la photo du métier', (
      tester,
    ) async {
      await tester.pumpApp(
        SizedBox(
          width: 200,
          child: _card(
            imageUrl: 'https://cdn.test/broken.jpg',
            imageAsset: 'assets/images/portrait.jpg',
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Sous flutter test, le réseau répond 400 : l'`errorBuilder` prend le relais.
      expect(_providers(tester).any((p) => p is AssetImage), isTrue);
    });
  });
}
