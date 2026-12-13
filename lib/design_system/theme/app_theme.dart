import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/wall.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Thèmes clair (beige, jaune, noir) et sombre (noir chaud, jaune) construits
/// à partir des jetons de [AppPalette].
abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light, SemanticColors.light);

  static ThemeData get dark => _build(Brightness.dark, SemanticColors.dark);

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppPalette.sun,
    onPrimary: AppPalette.ink,
    primaryContainer: AppPalette.butter,
    onPrimaryContainer: AppPalette.ink,
    secondary: AppPalette.ink,
    onSecondary: AppPalette.cream,
    secondaryContainer: AppPalette.sand,
    onSecondaryContainer: AppPalette.ink,
    tertiary: AppPalette.mustard,
    onTertiary: AppPalette.cream,
    tertiaryContainer: AppPalette.lemon,
    onTertiaryContainer: AppPalette.ink,
    error: AppPalette.criticalLight,
    onError: AppPalette.cream,
    surface: AppPalette.cream,
    onSurface: AppPalette.ink,
    onSurfaceVariant: AppPalette.taupe,
    surfaceContainerLowest: AppPalette.white,
    surfaceContainerLow: AppPalette.white,
    surfaceContainer: AppPalette.oat,
    surfaceContainerHigh: AppPalette.sand,
    surfaceContainerHighest: AppPalette.tan,
    outline: AppPalette.stone,
    outlineVariant: AppPalette.tan,
    inverseSurface: AppPalette.ink,
    onInverseSurface: AppPalette.cream,
    inversePrimary: AppPalette.sun,
    shadow: AppPalette.ink,
    scrim: AppPalette.ink,
    surfaceTint: Colors.transparent,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppPalette.sun,
    onPrimary: AppPalette.ink,
    primaryContainer: AppPalette.bronze,
    onPrimaryContainer: AppPalette.lemon,
    secondary: AppPalette.sand,
    onSecondary: AppPalette.ink,
    secondaryContainer: AppPalette.night4,
    onSecondaryContainer: AppPalette.parchment,
    tertiary: AppPalette.banana,
    onTertiary: AppPalette.ink,
    tertiaryContainer: AppPalette.night3,
    onTertiaryContainer: AppPalette.banana,
    error: AppPalette.criticalDark,
    onError: AppPalette.ink,
    surface: AppPalette.night,
    onSurface: AppPalette.parchment,
    onSurfaceVariant: AppPalette.parchmentDim,
    surfaceContainerLowest: AppPalette.night,
    surfaceContainerLow: AppPalette.night1,
    surfaceContainer: AppPalette.night2,
    surfaceContainerHigh: AppPalette.night3,
    surfaceContainerHighest: AppPalette.night4,
    outline: AppPalette.stone,
    outlineVariant: AppPalette.nightLine,
    inverseSurface: AppPalette.parchment,
    onInverseSurface: AppPalette.ink,
    inversePrimary: AppPalette.mustard,
    shadow: AppPalette.ink,
    scrim: AppPalette.ink,
    surfaceTint: Colors.transparent,
  );

  /// Police géométrique embarquée (assets/fonts, licence OFL) ; le latin
  /// seulement : le texte arabe retombe sur la police du système.
  static const String _fontFamily = 'PlusJakartaSans';

  static ThemeData _build(Brightness brightness, SemanticColors semantic) {
    final scheme = brightness == Brightness.light ? _lightScheme : _darkScheme;
    final base = ThemeData(
      useMaterial3: true,
      fontFamily: _fontFamily,
      colorScheme: scheme,
      brightness: brightness,
      extensions: <ThemeExtension<dynamic>>[semantic],
    );

    final radius = BorderRadius.circular(AppRadii.md);
    final pill = BorderRadius.circular(AppRadii.pill);
    OutlineInputBorder border(Color color, {double width = 1}) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    const minSize = Size(AppSpacing.minTapTarget, AppSpacing.minTapTarget + 4);
    final buttonShape = RoundedRectangleBorder(borderRadius: pill);
    final buttonLabel = base.textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.w800,
      letterSpacing: 0.2,
    );

    // Titres plus marqués et plus serrés : l'allure « magazine » de la marque.
    TextStyle? bold(TextStyle? style, FontWeight weight, double spacing) =>
        style?.copyWith(fontWeight: weight, letterSpacing: spacing);
    final text = base.textTheme;
    final textTheme = text
        .copyWith(
          displayLarge: bold(text.displayLarge, FontWeight.w800, -1),
          displayMedium: bold(text.displayMedium, FontWeight.w800, -0.8),
          displaySmall: bold(text.displaySmall, FontWeight.w800, -0.6),
          headlineLarge: bold(text.headlineLarge, FontWeight.w800, -0.5),
          headlineMedium: bold(text.headlineMedium, FontWeight.w800, -0.4),
          headlineSmall: bold(text.headlineSmall, FontWeight.w800, -0.3),
          titleLarge: bold(text.titleLarge, FontWeight.w700, -0.2),
          titleMedium: bold(text.titleMedium, FontWeight.w700, 0),
          titleSmall: bold(text.titleSmall, FontWeight.w700, 0),
          labelLarge: bold(text.labelLarge, FontWeight.w700, 0.1),
        )
        .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);

    final navLabel = WidgetStateProperty.resolveWith<TextStyle?>(
      (states) => textTheme.labelMedium?.copyWith(
        fontWeight: states.contains(WidgetState.selected)
            ? FontWeight.w800
            : FontWeight.w600,
        color: states.contains(WidgetState.selected)
            ? scheme.onSurface
            : scheme.onSurfaceVariant,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: Colors.transparent,
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final p in TargetPlatform.values)
            p: const WallTransitionsBuilder(),
        },
      ),
      textTheme: textTheme,
      // En-tête sobre : transparent sur le fond mural, titre en gras, retour
      // dans un disque blanc (nuit en sombre). Plus de capsule noire.
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 64,
        centerTitle: false,
        systemOverlayStyle: brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        iconTheme: IconThemeData(color: scheme.onSurface),
        actionsIconTheme: IconThemeData(color: scheme.onSurface),
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: scheme.onSurface,
        ),
      ),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) => const _BackDisc(),
      ),
      cardTheme: CardThemeData(
        elevation: brightness == Brightness.dark ? 0 : 2,
        shadowColor: AppPalette.ink.withValues(alpha: 0.10),
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          side: brightness == Brightness.dark
              ? BorderSide(color: scheme.outlineVariant)
              : BorderSide.none,
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: border(scheme.outline),
        enabledBorder: border(scheme.outlineVariant, width: 1.5),
        // Le jaune vif ne se voit pas sur du beige : le focus utilise le
        // jaune profond en clair, le jaune vif en sombre.
        focusedBorder: border(scheme.tertiary, width: 2),
        errorBorder: border(scheme.error),
        focusedErrorBorder: border(scheme.error, width: 2),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style:
            FilledButton.styleFrom(
              minimumSize: minSize,
              shape: buttonShape,
              textStyle: buttonLabel,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              elevation: 0,
            ).copyWith(
              // Jaune « soleil » en dégradé quand le bouton est actif.
              backgroundBuilder: (context, states, child) {
                if (states.contains(WidgetState.disabled)) return child!;
                return DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: AppGradients.sun,
                    borderRadius: pill,
                    boxShadow: [
                      BoxShadow(
                        color: AppPalette.honey.withValues(alpha: 0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: child,
                );
              },
              backgroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.disabled)
                    ? scheme.onSurface.withValues(alpha: 0.12)
                    : Colors.transparent,
              ),
              shadowColor: const WidgetStatePropertyAll(Colors.transparent),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minSize,
          shape: buttonShape,
          textStyle: buttonLabel,
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.onSurface, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: minSize,
          shape: buttonShape,
          textStyle: buttonLabel,
          foregroundColor: semantic.accent,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: scheme.onSurface),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: pill),
        side: BorderSide(color: scheme.outlineVariant),
        backgroundColor: scheme.surfaceContainerLow,
        selectedColor: scheme.primary,
        checkmarkColor: scheme.onPrimary,
        labelStyle: textTheme.labelLarge?.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: scheme.onPrimary,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.primary,
        indicatorShape: RoundedRectangleBorder(borderRadius: pill),
        elevation: 3,
        shadowColor: scheme.shadow,
        labelTextStyle: navLabel,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? scheme.onPrimary
                : scheme.onSurfaceVariant,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        indicatorColor: scheme.primary,
        indicatorShape: RoundedRectangleBorder(borderRadius: pill),
        selectedLabelTextStyle: textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w800,
          color: scheme.onSurface,
        ),
        unselectedLabelTextStyle: textTheme.labelMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
        selectedIconTheme: IconThemeData(color: scheme.onPrimary),
        unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      ),
      // Onglets : texte noir (ou crème en sombre), soulignement jaune. Un texte
      // jaune sur du beige ne se lirait pas.
      tabBarTheme: TabBarThemeData(
        labelColor: AppPalette.ink,
        unselectedLabelColor: scheme.onSurfaceVariant,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: _PillIndicator(scheme.primary),
        dividerColor: Colors.transparent,
        labelStyle: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
        unselectedLabelStyle: textTheme.titleSmall,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.onPrimary
              : scheme.outline,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.surfaceContainerHigh,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.tertiary,
        linearTrackColor: scheme.surfaceContainerHigh,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 12,
        shadowColor: AppPalette.ink.withValues(alpha: 0.35),
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: scheme.onSurface,
          fontWeight: FontWeight.w800,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.xl),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: scheme.outlineVariant,
        modalBarrierColor: AppPalette.ink.withValues(alpha: 0.55),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadii.xl + AppSpacing.sm),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        space: AppSpacing.lg,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: pill),
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
      ),
    );
  }
}

/// Accès abrégé aux éléments du thème, pour garder les pages lisibles.
extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  SemanticColors get semantic => Theme.of(this).extension<SemanticColors>()!;
}

/// Flèche de retour dans un disque de la couleur des cartes (ombre douce en
/// clair), lisible sur le fond mural.
class _BackDisc extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.brightnessOf(context) == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: dark ? AppPalette.night3 : AppPalette.white,
        shape: BoxShape.circle,
        boxShadow: dark ? null : AppShadows.soft(Brightness.light),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Icon(
          Icons.arrow_back_rounded,
          color: scheme.onSurface,
          size: AppSpacing.xl - AppSpacing.xs,
        ),
      ),
    );
  }
}

/// Indicateur d'onglet : pastille pleine, légèrement rentrée.
class _PillIndicator extends Decoration {
  const new(this.color);

  final Color color;

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) => _PillPainter(color);
}

class _PillPainter extends BoxPainter {
  new(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size;
    if (size == null) return;
    final rect = (offset & size).deflate(AppSpacing.xs);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(AppRadii.pill)),
      Paint()..color = color,
    );
  }
}
