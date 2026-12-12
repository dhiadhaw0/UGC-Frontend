import 'package:material_ui/material_ui.dart';

/// Palette de marque : **jaunes** (du beurre au bronze), **beiges** et **noir**
/// chaud. C'est le seul endroit où une couleur s'écrit ; les pages passent par
/// le thème (`context.colors`, `context.semantic`) ou par ces jetons.
abstract final class AppPalette {
  // --- Noir -----------------------------------------------------------------
  /// Noir chaud (texte, boutons secondaires, fond du thème sombre).
  static const Color ink = Color(0xFF14110A);
  static const Color charcoal = Color(0xFF26221A);

  // --- Jaunes, du plus clair au plus profond --------------------------------
  static const Color lemon = Color(0xFFFFF6CC);
  static const Color butter = Color(0xFFFFEC99);
  static const Color banana = Color(0xFFFFE066);
  static const Color sun = Color(0xFFFFCC1F);
  static const Color honey = Color(0xFFF2B100);
  static const Color amber = Color(0xFFD99700);
  static const Color mustard = Color(0xFF9A6A00);
  static const Color bronze = Color(0xFF7A5600);

  /// Les jaunes « vifs », pour les décors et les avatars.
  static const List<Color> yellows = [banana, sun, honey, amber, butter];

  /// Blanc franc des cartes sur fond crème (cartes qui « flottent »).
  static const Color white = Color(0xFFFFFFFF);

  // --- Beiges ---------------------------------------------------------------
  static const Color cream = Color(0xFFFFFBEF);
  static const Color linen = Color(0xFFF7F0DF);
  static const Color oat = Color(0xFFF1E8D0);
  static const Color sand = Color(0xFFEBDDBE);
  static const Color tan = Color(0xFFDDD0AE);
  static const Color taupe = Color(0xFF554C38);
  static const Color stone = Color(0xFF8A7F63);

  // --- Sombre : noirs chauds et beiges clairs ---------------------------------
  static const Color night = Color(0xFF121009);
  static const Color night1 = Color(0xFF1A170E);
  static const Color night2 = Color(0xFF221E13);
  static const Color night3 = Color(0xFF2B2619);
  static const Color night4 = Color(0xFF353020);
  static const Color parchment = Color(0xFFF5EEDB);
  static const Color parchmentDim = Color(0xFFCBBF9F);
  static const Color nightLine = Color(0xFF4A4330);

  // --- Sémantiques claires ----------------------------------------------------
  static const Color successLight = Color(0xFF166B42);
  static const Color warningLight = Color(0xFF8A5A00);
  static const Color criticalLight = Color(0xFFB3261E);
  static const Color infoLight = Color(0xFF1F5FBF);

  // --- Sémantiques sombres ----------------------------------------------------
  static const Color successDark = Color(0xFF6FD39B);
  static const Color warningDark = Color(0xFFF2B84B);
  static const Color criticalDark = Color(0xFFFF8A80);
  static const Color infoDark = Color(0xFF8DB8FF);
}

/// Dégradés de marque (bandeaux, cartes « vedette »).
abstract final class AppGradients {
  /// Soleil : du beurre clair au miel.
  static const LinearGradient sun = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: [AppPalette.banana, AppPalette.sun, AppPalette.honey],
  );

  /// Or profond, pour les accents sur fond sombre.
  static const LinearGradient gold = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: [AppPalette.sun, AppPalette.amber],
  );
}

/// Ton sémantique d'un statut : sert aux badges et aux libellés (section 7 du
/// spec). Le sens n'est jamais porté par la couleur seule : chaque ton est
/// accompagné d'une icône et d'un libellé.
enum StatusTone { neutral, positive, accent, attention, critical, info }

/// Couleurs sémantiques (succès, attention, critique, information) et
/// « accent » (jaune lisible en texte) exposées via le thème :
/// `Theme.of(context).extension<SemanticColors>()`.
@immutable
class SemanticColors extends ThemeExtension<SemanticColors> {
  const new({
    required this.success,
    required this.warning,
    required this.critical,
    required this.info,
    required this.accent,
  });

  static const SemanticColors light = SemanticColors(
    success: AppPalette.successLight,
    warning: AppPalette.warningLight,
    critical: AppPalette.criticalLight,
    info: AppPalette.infoLight,
    accent: AppPalette.bronze,
  );

  static const SemanticColors dark = SemanticColors(
    success: AppPalette.successDark,
    warning: AppPalette.warningDark,
    critical: AppPalette.criticalDark,
    info: AppPalette.infoDark,
    accent: AppPalette.banana,
  );

  final Color success;
  final Color warning;
  final Color critical;
  final Color info;

  /// Jaune de marque utilisable comme **couleur de texte** (bronze en clair,
  /// jaune vif en sombre) : le jaune vif seul ne se lit pas sur du beige.
  final Color accent;

  /// Couleur de premier plan (texte, icône) pour un ton.
  Color foreground(StatusTone tone, ColorScheme scheme) => switch (tone) {
    StatusTone.neutral => scheme.onSurfaceVariant,
    StatusTone.positive => success,
    StatusTone.accent => accent,
    StatusTone.attention => warning,
    StatusTone.critical => critical,
    StatusTone.info => info,
  };

  /// Fond discret d'un badge : le premier plan à faible opacité sur la surface.
  Color background(StatusTone tone, ColorScheme scheme) =>
      foreground(tone, scheme).withValues(alpha: 0.14);

  @override
  SemanticColors copyWith({
    Color? success,
    Color? warning,
    Color? critical,
    Color? info,
    Color? accent,
  }) => SemanticColors(
    success: success ?? this.success,
    warning: warning ?? this.warning,
    critical: critical ?? this.critical,
    info: info ?? this.info,
    accent: accent ?? this.accent,
  );

  @override
  SemanticColors lerp(ThemeExtension<SemanticColors>? other, double t) {
    if (other is! SemanticColors) return this;
    return SemanticColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
      info: Color.lerp(info, other.info, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
    );
  }
}
