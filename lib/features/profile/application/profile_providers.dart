import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/profile/data/brand_profile_repository.dart';
import 'package:yougc/features/profile/data/creator_profile_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil de la marque connectée. `autoDispose` : relu à chaque ouverture et
/// oublié à la déconnexion.
final FutureProvider<BrandView> brandProfileProvider =
    FutureProvider.autoDispose<BrandView>(
      (ref) => ref.watch(brandProfileRepositoryProvider).get(),
    );

/// Profil du créateur connecté.
final FutureProvider<CreatorView> ownCreatorProfileProvider =
    FutureProvider.autoDispose<CreatorView>(
      (ref) => ref.watch(creatorProfileRepositoryProvider).me(),
    );

/// État de validation du créateur connecté (dérivé de son profil).
final FutureProvider<VerificationStatus> creatorVerificationProvider =
    FutureProvider.autoDispose<VerificationStatus>((ref) async {
      final profile = await ref.watch(ownCreatorProfileProvider.future);
      return profile.verificationStatus ??
          VerificationStatus.unknownDefaultOpenApi;
    });

/// Profil public d'un créateur (`/creators/:id`).
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final creatorByIdProvider = FutureProvider.autoDispose
    .family<CreatorView, String>(
      (ref, id) => ref.watch(creatorProfileRepositoryProvider).byId(id),
    );
