import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/features/content/domain/content_blocks.dart';

void main() {
  test('titres, paragraphes et puces', () {
    final blocks = parseContentBody(
      '## Titre\n\nPremière ligne\nsuite.\n\n- un\n- deux\n\nFin.',
    );
    expect(blocks, hasLength(4));
    expect((blocks[0] as HeadingBlock).text, 'Titre');
    expect((blocks[1] as ParagraphBlock).text, 'Première ligne suite.');
    expect((blocks[2] as BulletsBlock).items, ['un', 'deux']);
    expect((blocks[3] as ParagraphBlock).text, 'Fin.');
  });

  test('fins de ligne Windows et texte vide', () {
    expect(parseContentBody(''), isEmpty);
    final blocks = parseContentBody('## A\r\n\r\n- x\r\n- y');
    expect(blocks, hasLength(2));
    expect((blocks[1] as BulletsBlock).items, ['x', 'y']);
  });

  test('aucun balisage libre : du HTML reste du texte', () {
    final blocks = parseContentBody('<img src="http://x"> [lien](http://x)');
    expect(blocks.single, isA<ParagraphBlock>());
    expect(
      (blocks.single as ParagraphBlock).text,
      '<img src="http://x"> [lien](http://x)',
    );
  });
}
