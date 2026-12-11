import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Rangée de filtres : puces à choix unique, défilante. [options] associe une
/// valeur à son libellé ; [selected] est la valeur active.
class FilterChipBar<T> extends StatelessWidget {
  const new({
    required this.options,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.sm,
    ),
    child: Row(
      children: [
        for (final (value, label) in options)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
            child: ChoiceChip(
              label: Text(label),
              selected: selected == value,
              onSelected: (_) => onSelected(value),
            ),
          ),
      ],
    ),
  );
}
