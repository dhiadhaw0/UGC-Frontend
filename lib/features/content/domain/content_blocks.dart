/// Bloc d'un texte de contenu public.
sealed class ContentBlock {
  const new();
}

/// Titre de section (`## Titre`).
final class HeadingBlock extends ContentBlock {
  const new(this.text);
  final String text;
}

/// Paragraphe (lignes consécutives réunies par une espace).
final class ParagraphBlock extends ContentBlock {
  const new(this.text);
  final String text;
}

/// Liste à puces (`- point`).
final class BulletsBlock extends ContentBlock {
  const new(this.items);
  final List<String> items;
}

/// Découpe le corps d'une page (texte brut : `## ` titres, `- ` puces, lignes
/// vides entre paragraphes) en blocs. Pas de balisage libre : un texte venu du
/// serveur ne peut ni charger de ressource ni ouvrir de lien.
List<ContentBlock> parseContentBody(String body) {
  final blocks = <ContentBlock>[];
  final paragraph = <String>[];
  final bullets = <String>[];

  void flushParagraph() {
    if (paragraph.isEmpty) return;
    blocks.add(ParagraphBlock(paragraph.join(' ')));
    paragraph.clear();
  }

  void flushBullets() {
    if (bullets.isEmpty) return;
    blocks.add(BulletsBlock(List.unmodifiable(bullets)));
    bullets.clear();
  }

  for (final raw in body.replaceAll('\r\n', '\n').split('\n')) {
    final line = raw.trim();
    if (line.isEmpty) {
      flushParagraph();
      flushBullets();
    } else if (line.startsWith('## ')) {
      flushParagraph();
      flushBullets();
      blocks.add(HeadingBlock(line.substring(3).trim()));
    } else if (line.startsWith('- ')) {
      flushParagraph();
      bullets.add(line.substring(2).trim());
    } else {
      flushBullets();
      paragraph.add(line);
    }
  }
  flushParagraph();
  flushBullets();
  return blocks;
}
