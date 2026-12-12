import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/onboarding/data/onboarding_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Checklist d'accueil du compte courant (`autoDispose` : propre à
/// l'utilisateur, elle disparaît à la déconnexion). Une action qui fait avancer
/// une étape (profil, portfolio, paiement…) peut l'invalider pour la relire.
final FutureProvider<OnboardingChecklist> onboardingProvider =
    FutureProvider.autoDispose<OnboardingChecklist>(
      (ref) => ref.watch(onboardingRepositoryProvider).checklist(),
    );
