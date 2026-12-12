import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/features/reviews/data/public_review_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Avis reçus par un créateur (page par page).
class CreatorReviewsController extends PagedNotifier<PublicReviewView> {
  new(this.creatorId);

  final String creatorId;

  @override
  Future<PageChunk<PublicReviewView>> load(int page) =>
      ref.read(publicReviewRepositoryProvider).ofCreator(creatorId, page);

  @override
  String? idOf(PublicReviewView item) => item.id;
}

final creatorReviewsProvider = AsyncNotifierProvider.autoDispose
    .family<CreatorReviewsController, Paged<PublicReviewView>, String>(
      CreatorReviewsController.new,
    );

/// Avis reçus par une marque (donnés par des créateurs).
class BrandReviewsController extends PagedNotifier<PublicReviewView> {
  new(this.brandId);

  final String brandId;

  @override
  Future<PageChunk<PublicReviewView>> load(int page) =>
      ref.read(publicReviewRepositoryProvider).ofBrand(brandId, page);

  @override
  String? idOf(PublicReviewView item) => item.id;
}

final brandReviewsProvider = AsyncNotifierProvider.autoDispose
    .family<BrandReviewsController, Paged<PublicReviewView>, String>(
      BrandReviewsController.new,
    );

/// Réponse à un avis reçu. Après l'appel, réussi **ou refusé** (déjà répondu),
/// on relit les listes : le serveur est seul juge de `canReply`.
class ReviewReplyActions extends ActionNotifier {
  Future<bool> reply(String reviewId, String text) async {
    try {
      return await run(
        () => ref.read(publicReviewRepositoryProvider).reply(reviewId, text),
      );
    } finally {
      if (ref.mounted) {
        ref
          ..invalidate(creatorReviewsProvider)
          ..invalidate(brandReviewsProvider);
      }
    }
  }
}

final reviewReplyActionsProvider =
    NotifierProvider.autoDispose<ReviewReplyActions, ActionState>(
      ReviewReplyActions.new,
    );
