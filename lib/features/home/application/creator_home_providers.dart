import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/home/data/creator_home_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Vues du profil et délai de validation du créateur connecté. `autoDispose` :
/// disparaît à la déconnexion.
final FutureProvider<CreatorHomeView> creatorHomeProvider =
    FutureProvider.autoDispose<CreatorHomeView>(
      (ref) => ref.watch(creatorHomeRepositoryProvider).home(),
    );
