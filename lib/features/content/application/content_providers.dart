import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/content/data/content_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Liste publique d'une famille de contenu dans une langue (le serveur sert
/// le français quand la traduction manque).
typedef ContentListKey = ({
  ContentKind kind,
  String language,
  String? category,
});

/// Une page de contenu : famille, identifiant court, langue demandée.
typedef ContentPageKey = ({ContentKind kind, String slug, String language});

final contentListProvider = FutureProvider.autoDispose
    .family<List<ContentPageSummary>, ContentListKey>(
      (ref, key) => ref
          .watch(contentRepositoryProvider)
          .list(key.kind, language: key.language, category: key.category),
    );

final contentPageProvider = FutureProvider.autoDispose
    .family<ContentPageView, ContentPageKey>(
      (ref, key) => ref
          .watch(contentRepositoryProvider)
          .page(key.kind, key.slug, language: key.language),
    );

/// Toutes les pages (publiées ou non), pour l'administrateur.
final adminContentProvider = FutureProvider.autoDispose
    .family<List<ContentPageView>, ContentKind?>(
      (ref, kind) => ref.watch(contentRepositoryProvider).adminList(kind),
    );

/// Gestion des pages par l'administrateur. Relit tout après chaque action,
/// réussie ou refusée (doublon, texte trop long : le serveur tranche).
class ContentActions extends ActionNotifier {
  Future<bool> _act(Future<void> Function(ContentRepository r) call) =>
      run(() async {
        try {
          await call(ref.read(contentRepositoryProvider));
        } finally {
          ref
            ..invalidate(adminContentProvider)
            ..invalidate(contentListProvider)
            ..invalidate(contentPageProvider);
        }
      });

  void reset() => state = const ActionState();

  Future<bool> create(ContentPageRequest request) =>
      _act((r) => r.create(request));

  Future<bool> update(String id, ContentPageRequest request) =>
      _act((r) => r.update(id, request));

  Future<bool> delete(String id) => _act((r) => r.delete(id));
}

final NotifierProvider<ContentActions, ActionState> contentActionsProvider =
    NotifierProvider.autoDispose<ContentActions, ActionState>(
      ContentActions.new,
    );
