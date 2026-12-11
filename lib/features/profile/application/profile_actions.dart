import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/data/brand_profile_repository.dart';
import 'package:yougc/features/profile/data/creator_profile_repository.dart';
import 'package:yougc/features/profile/data/report_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Enregistre le profil marque, puis relit le serveur (source de vérité).
class BrandProfileController extends ActionNotifier {
  Future<bool> save(BrandUpdate update) => run(() async {
    await ref.read(brandProfileRepositoryProvider).update(update);
    ref.invalidate(brandProfileProvider);
  });
}

/// Enregistre le profil créateur, puis relit le serveur.
class CreatorProfileController extends ActionNotifier {
  Future<bool> save(CreatorUpdate update) => run(() async {
    await ref.read(creatorProfileRepositoryProvider).update(update);
    ref.invalidate(ownCreatorProfileProvider);
  });
}

/// Remplace le calendrier de disponibilités.
class AvailabilityController extends ActionNotifier {
  Future<bool> save(List<AvailabilityEntry> entries) => run(() async {
    await ref
        .read(creatorProfileRepositoryProvider)
        .replaceAvailability(entries);
    ref.invalidate(ownCreatorProfileProvider);
  });
}

/// Signalement d'un contenu : élément de portfolio ou message de chat.
class ReportContentController extends ActionNotifier {
  Future<bool> submit({
    required ReportTargetType targetType,
    required String targetId,
    required ReportReason reason,
    String? details,
  }) => run(
    () => ref
        .read(reportRepositoryProvider)
        .report(
          targetType: targetType,
          targetId: targetId,
          reason: reason,
          details: details,
        ),
  );
}

final NotifierProvider<BrandProfileController, ActionState>
brandProfileControllerProvider =
    NotifierProvider.autoDispose<BrandProfileController, ActionState>(
      BrandProfileController.new,
    );
final NotifierProvider<CreatorProfileController, ActionState>
creatorProfileControllerProvider =
    NotifierProvider.autoDispose<CreatorProfileController, ActionState>(
      CreatorProfileController.new,
    );
final NotifierProvider<AvailabilityController, ActionState>
availabilityControllerProvider =
    NotifierProvider.autoDispose<AvailabilityController, ActionState>(
      AvailabilityController.new,
    );
final NotifierProvider<ReportContentController, ActionState>
reportContentControllerProvider =
    NotifierProvider.autoDispose<ReportContentController, ActionState>(
      ReportContentController.new,
    );
