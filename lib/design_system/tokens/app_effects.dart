import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';

/// Ombres douces des cartes « flottantes » : larges, très transparentes, jamais
/// de contour dur. En sombre, une ombre ne se voit pas : on la supprime et le
/// relief vient de la teinte de la surface.
abstract final class AppShadows {
  static List<BoxShadow> soft(Brightness brightness) =>
      brightness == Brightness.dark
      ? const []
      : [
          BoxShadow(
            color: AppPalette.ink.withValues(alpha: 0.07),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: AppPalette.ink.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ];

  /// Barre de navigation flottante : plus marquée, elle se détache du contenu.
  static List<BoxShadow> floating(Brightness brightness) => [
    BoxShadow(
      color: AppPalette.ink.withValues(
        alpha: brightness == Brightness.dark ? 0.5 : 0.28,
      ),
      blurRadius: 28,
      offset: const Offset(0, 12),
    ),
  ];
}

/// Dégradés posés sur une photo pour garder le texte lisible.
abstract final class AppScrims {
  /// Du transparent (haut) au noir (bas) : titre blanc en bas d'une photo.
  static const LinearGradient photoBottom = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x00000000), Color(0x59000000), Color(0xCC000000)],
    stops: [0.35, 0.65, 1],
  );

  /// Voile léger sur toute la photo (texte posé au milieu).
  static const Color photoVeil = Color(0x33000000);
}

/// Photos fournies avec l'application (`assets/images`, crédits dans
/// `CREDITS.md`). Une page ne cite jamais un chemin : elle passe par ces
/// constantes.
abstract final class AppImages {
  static const String fashion = 'assets/images/fashion.jpg';
  static const String portrait = 'assets/images/portrait.jpg';
  static const String video = 'assets/images/video.jpg';
  static const String podcast = 'assets/images/podcast.jpg';
  static const String event = 'assets/images/event.jpg';
  static const String conference = 'assets/images/conference.jpg';
  static const String product = 'assets/images/product.jpg';
  static const String crew = 'assets/images/crew.jpg';
  static const String team = 'assets/images/team.jpg';
}
