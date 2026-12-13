/// Espacements autorisés : jamais de valeur libre dans les pages.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  /// Taille minimale d'une cible tactile (accessibilité).
  static const double minTapTarget = 48;
}

/// Rayons de bordure.
abstract final class AppRadii {
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double pill = 999;
}

/// Largeurs de rupture de la mise en page adaptative.
abstract final class AppBreakpoints {
  /// En dessous : mobile (liste seule).
  static const double tablet = 600;

  /// À partir de : ordinateur (liste + détail).
  static const double desktop = 1024;

  /// Largeur maximale d'un contenu de formulaire ou de page de lecture.
  static const double contentMax = 640;

  /// Largeur maximale de l'accueil public (web) : hors de ce cadre, marges.
  static const double landingMax = 1080;

  /// Largeur d'une colonne du tableau Kanban des tâches.
  static const double kanbanColumn = 300;

  /// Largeur d'une tuile d'indicateur (tableau de bord).
  static const double tileWidth = 200;
}

/// Durées d'animation.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);

  /// Entrées d'écran (apparition d'une carte, d'un bandeau).
  static const Duration enter = Duration(milliseconds: 450);

  /// Décalage entre deux éléments d'une liste qui apparaît.
  static const Duration stagger = Duration(milliseconds: 70);

  /// Compteur qui « monte » jusqu'à sa valeur.
  static const Duration count = Duration(milliseconds: 900);
}
