import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/agency/application/agency_actions.dart';
import 'package:yougc_api/yougc_api.dart';

/// Efface, à l'ouverture d'un écran à formulaire, l'échec laissé par une autre
/// action (le contrôleur d'actions est partagé).
mixin ResetAgencyActions<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(agencyActionsProvider.notifier).reset();
      }),
    );
  }
}

/// Nom d'un membre (nom affiché, sinon identifiant public).
String memberName(AgencyMemberView member) =>
    member.creator?.displayName ?? member.creator?.username ?? '';

/// Les membres déjà dans l'agence (pas les invités).
List<AgencyMemberView> activeMembers(AgencyView agency) => [
  for (final m in agency.members ?? const <AgencyMemberView>[])
    if (m.status == AgencyMemberStatus.ACTIVE) m,
];
