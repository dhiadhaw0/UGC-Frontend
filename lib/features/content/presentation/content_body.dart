import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/content/domain/content_blocks.dart';

/// Corps d'une page de contenu : titres, paragraphes et puces (voir
/// [parseContentBody]). Le texte est sélectionnable (conditions, FAQ).
class ContentBody extends StatelessWidget {
  const new({required this.body, super.key});

  final String body;

  @override
  Widget build(BuildContext context) {
    final blocks = parseContentBody(body);
    return SelectionArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final block in blocks)
            switch (block) {
              HeadingBlock(:final text) => Padding(
                padding: const EdgeInsetsDirectional.only(
                  top: AppSpacing.lg,
                  bottom: AppSpacing.sm,
                ),
                child: Semantics(
                  header: true,
                  child: Text(text, style: context.text.titleMedium),
                ),
              ),
              ParagraphBlock(:final text) => Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: AppSpacing.sm,
                ),
                child: Text(text, style: context.text.bodyLarge),
              ),
              BulletsBlock(:final items) => Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final item in items)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: AppSpacing.xs,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                end: AppSpacing.sm,
                              ),
                              child: Text('•', style: context.text.bodyLarge),
                            ),
                            Expanded(
                              child: Text(item, style: context.text.bodyLarge),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            },
        ],
      ),
    );
  }
}
