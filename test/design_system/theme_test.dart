import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';

void main() {
  group('AppTheme', () {
    test('thèmes clair et sombre, Material 3', () {
      expect(AppTheme.light.brightness, Brightness.light);
      expect(AppTheme.dark.brightness, Brightness.dark);
      expect(AppTheme.light.useMaterial3, isTrue);
    });

    test('les couleurs sémantiques sont présentes dans les deux thèmes', () {
      expect(AppTheme.light.extension<SemanticColors>(), isNotNull);
      expect(AppTheme.dark.extension<SemanticColors>(), isNotNull);
    });

    test('chaque ton a un premier plan et un fond distincts', () {
      final scheme = AppTheme.light.colorScheme;
      for (final tone in StatusTone.values) {
        final fg = SemanticColors.light.foreground(tone, scheme);
        final bg = SemanticColors.light.background(tone, scheme);
        expect(fg, isNot(bg), reason: '$tone');
      }
    });

    test('lerp entre deux jeux de couleurs sémantiques', () {
      final mid = SemanticColors.light.lerp(SemanticColors.dark, 0.5);
      expect(mid.success, isNot(SemanticColors.light.success));
    });

    test('contraste suffisant du texte sur la surface (WCAG AA, 4,5:1)', () {
      for (final theme in [AppTheme.light, AppTheme.dark]) {
        final s = theme.colorScheme;
        expect(_contrast(s.onSurface, s.surface), greaterThanOrEqualTo(4.5));
        expect(
          _contrast(s.onSurfaceVariant, s.surface),
          greaterThanOrEqualTo(4.5),
        );
      }
    });

    test('contraste des couleurs sémantiques sur la surface (AA)', () {
      final pairs = {
        SemanticColors.light: AppTheme.light.colorScheme.surface,
        SemanticColors.dark: AppTheme.dark.colorScheme.surface,
      };
      for (final entry in pairs.entries) {
        for (final color in [
          entry.key.success,
          entry.key.warning,
          entry.key.critical,
          entry.key.info,
        ]) {
          expect(_contrast(color, entry.value), greaterThanOrEqualTo(4.5));
        }
      }
    });
  });
}

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}
