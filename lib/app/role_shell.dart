import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/floating_nav_bar.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/chat/application/conversations_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Destination de navigation d'un shell.
class ShellDestination {
  const new({
    required this.route,
    required this.icon,
    required this.selectedIcon,
    required this.label,
    this.extraPrefixes = const [],
    this.showsUnreadMessages = false,
    this.section,
  });

  final String route;
  final IconData icon;
  final IconData selectedIcon;
  final String Function(AppLocalizations l10n) label;

  /// Autres chemins rattachés à cet onglet (ex. le profil public d'un créateur
  /// garde « Créateurs » sélectionné).
  final List<String> extraPrefixes;

  /// Affiche la pastille des messages non lus.
  final bool showsUnreadMessages;

  /// Rubrique du back-office (`GET /admin/me`) : l'onglet est masqué quand le
  /// rôle de l'administrateur ne la couvre pas.
  final String? section;

  bool matches(String location) =>
      location == route ||
      location.startsWith('$route/') ||
      extraPrefixes.any((p) => location == p || location.startsWith('$p/'));
}

/// Destinations selon le rôle. Les phases suivantes en ajoutent (réservations,
/// campagnes, missions, paiements, litiges…).
List<ShellDestination> destinationsFor(AppRole role) {
  final home = ShellDestination(
    route: AppRoutes.homeFor(role),
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    label: (l10n) => l10n.navHome,
  );
  final settings = ShellDestination(
    route: AppRoutes.settings,
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings,
    label: (l10n) => l10n.navSettings,
  );
  final messages = ShellDestination(
    route: AppRoutes.chat,
    icon: Icons.chat_bubble_outline,
    selectedIcon: Icons.chat_bubble,
    label: (l10n) => l10n.navMessages,
    showsUnreadMessages: true,
  );
  return switch (role) {
    AppRole.brand => [
      home,
      ShellDestination(
        route: AppRoutes.brandBookings,
        icon: Icons.event_note_outlined,
        selectedIcon: Icons.event_note,
        label: (l10n) => l10n.navBookings,
      ),
      messages,
      ShellDestination(
        route: AppRoutes.brandCreators,
        extraPrefixes: const ['/creators'],
        icon: Icons.people_outline,
        selectedIcon: Icons.people,
        label: (l10n) => l10n.navCreators,
      ),
      settings,
    ],
    AppRole.creator => [
      home,
      ShellDestination(
        route: AppRoutes.creatorBookings,
        extraPrefixes: const [AppRoutes.creatorInvitations],
        icon: Icons.event_note_outlined,
        selectedIcon: Icons.event_note,
        label: (l10n) => l10n.navMissions,
      ),
      messages,
      ShellDestination(
        route: AppRoutes.creatorProfile,
        icon: Icons.person_outline,
        selectedIcon: Icons.person,
        label: (l10n) => l10n.navProfile,
      ),
      settings,
    ],
    AppRole.admin => [
      home,
      ShellDestination(
        route: AppRoutes.adminCreators,
        section: 'creators',
        icon: Icons.people_outline,
        selectedIcon: Icons.people,
        label: (l10n) => l10n.navCreators,
      ),
      ShellDestination(
        route: AppRoutes.adminPayments,
        section: 'payments',
        icon: Icons.payments_outlined,
        selectedIcon: Icons.payments,
        label: (l10n) => l10n.navAdminPayments,
      ),
      ShellDestination(
        route: AppRoutes.adminDisputes,
        section: 'disputes',
        icon: Icons.gavel_outlined,
        selectedIcon: Icons.gavel,
        label: (l10n) => l10n.navAdminDisputes,
      ),
      // Tout le reste de l'administration, y compris les réglages du compte :
      // la barre garde 5 entrées au plus.
      ShellDestination(
        route: AppRoutes.adminMore,
        extraPrefixes: const [
          AppRoutes.adminCurated,
          AppRoutes.adminCatalog,
          AppRoutes.adminSettings,
          AppRoutes.adminReports,
          AppRoutes.adminFiles,
          AppRoutes.adminAudit,
          AppRoutes.adminUsers,
          AppRoutes.adminTeam,
          AppRoutes.settings,
        ],
        icon: Icons.more_horiz,
        selectedIcon: Icons.more_horiz,
        label: (l10n) => l10n.navAdminMore,
      ),
    ],
  };
}

/// Coque de navigation d'un rôle : barre d'onglets en bas sur mobile, menu
/// latéral dès la largeur « tablette » (obligatoire pour l'admin, web).
class RoleShell extends ConsumerStatefulWidget {
  const new({
    required this.role,
    required this.location,
    required this.child,
    super.key,
  });

  final AppRole role;

  /// Chemin courant, pour sélectionner l'onglet.
  final String location;
  final Widget child;

  @override
  ConsumerState<RoleShell> createState() => _RoleShellState();
}

class _RoleShellState extends ConsumerState<RoleShell> {
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    // Pas de canal temps réel pour les compteurs de la barre : relecture
    // périodique de la pastille des messages (le chat ouvert, lui, est en
    // temps réel).
    if (destinationsFor(widget.role).any((d) => d.showsUnreadMessages)) {
      _poll = Timer.periodic(
        const Duration(minutes: 1),
        (_) => ref.invalidate(conversationsProvider),
      );
    }
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Widget _icon(ShellDestination d, IconData icon, int unreadMessages) {
    if (!d.showsUnreadMessages || unreadMessages == 0) return Icon(icon);
    return Badge(
      label: Text(unreadMessages > 99 ? '99+' : '$unreadMessages'),
      child: Icon(icon),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final role = widget.role;
    final child = widget.child;
    // Back-office : seuls les onglets que le rôle couvre (le serveur reste juge ;
    // tant que `/admin/me` n'a pas répondu, ou s'il échoue, tout est affiché).
    final sections = role == AppRole.admin
        ? ref.watch(adminSelfProvider).value?.sections
        : null;
    final destinations = [
      for (final d in destinationsFor(role))
        if (d.section == null ||
            sections == null ||
            sections.contains(d.section))
          d,
    ];
    final unreadMessages = destinations.any((d) => d.showsUnreadMessages)
        ? ref.watch(unreadMessagesProvider)
        : 0;
    final selected = _selectedIndex(destinations);
    final wide = MediaQuery.sizeOf(context).width >= AppBreakpoints.tablet;

    void go(int index) {
      if (index != selected) context.go(destinations[index].route);
    }

    if (wide) {
      return Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              NavigationRail(
                leading: const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: BrandMark(),
                ),
                selectedIndex: selected,
                onDestinationSelected: go,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  for (final d in destinations)
                    NavigationRailDestination(
                      icon: _icon(d, d.icon, unreadMessages),
                      selectedIcon: _icon(d, d.selectedIcon, unreadMessages),
                      label: Text(d.label(l10n)),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: GlowBackdrop(child: child)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      // La feuille de l'écran passe sous la barre flottante.
      extendBody: true,
      body: GlowBackdrop(child: SafeArea(child: child)),
      bottomNavigationBar: FloatingNavBar(
        selectedIndex: selected,
        onDestinationSelected: go,
        destinations: [
          for (final d in destinations)
            NavigationDestination(
              icon: _icon(d, d.icon, unreadMessages),
              selectedIcon: _icon(d, d.selectedIcon, unreadMessages),
              label: d.label(l10n),
            ),
        ],
      ),
    );
  }

  int _selectedIndex(List<ShellDestination> destinations) {
    // Dernière destination dont la route préfixe le chemin courant.
    var index = 0;
    for (var i = 0; i < destinations.length; i++) {
      if (destinations[i].matches(widget.location)) index = i;
    }
    return index;
  }
}
