import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/features/account/data/account_repository.dart';
import 'package:yougc/features/auth/application/session_controller.dart';
import 'package:yougc_api/yougc_api.dart';

/// Informations du compte (prénom, nom, téléphone). Oubliées à la déconnexion.
final FutureProvider<UserView> myAccountProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(accountRepositoryProvider).me(),
);

/// Enregistrement des informations du compte.
class AccountUpdateController extends ActionNotifier {
  Future<bool> save({
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    final ok = await run(() async {
      await ref
          .read(accountRepositoryProvider)
          .update(firstName: firstName, lastName: lastName, phone: phone);
    });
    if (ref.mounted) ref.invalidate(myAccountProvider);
    return ok;
  }
}

final NotifierProvider<AccountUpdateController, ActionState>
accountUpdateProvider =
    NotifierProvider.autoDispose<AccountUpdateController, ActionState>(
      AccountUpdateController.new,
    );

/// Export des données personnelles (`GET /me/export`) vers un fichier.
class DataExportController extends ActionNotifier {
  /// `true` si le fichier a été enregistré ; `false` si échec **ou** annulation
  /// (dans ce cas [ActionState.failure] reste vide).
  Future<bool> export() async {
    var saved = false;
    await run(() async {
      final bytes = await ref.read(accountRepositoryProvider).exportData();
      saved = await ref
          .read(fileSaveServiceProvider)
          .save(
            fileName: 'yougc-mes-donnees.json',
            bytes: bytes,
            mimeType: 'application/json',
          );
    });
    // Annulation par l'utilisateur : ni succès ni échec à afficher.
    if (!saved && ref.mounted && state.failure == null) {
      state = const ActionState();
    }
    return saved;
  }
}

final NotifierProvider<DataExportController, ActionState> dataExportProvider =
    NotifierProvider.autoDispose<DataExportController, ActionState>(
      DataExportController.new,
    );

/// Effacement du compte (mot de passe requis). Réussi, la session est fermée
/// **sans appel réseau** : le compte n'existe plus.
class AccountErasureController extends ActionNotifier {
  Future<bool> erase(String password) async {
    final ok = await run(() async {
      await ref.read(accountRepositoryProvider).erase(password);
    });
    if (ok && ref.mounted) {
      await ref.read(sessionProvider.notifier).signOutLocal();
    }
    return ok;
  }
}

final NotifierProvider<AccountErasureController, ActionState>
accountErasureProvider =
    NotifierProvider.autoDispose<AccountErasureController, ActionState>(
      AccountErasureController.new,
    );
