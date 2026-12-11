import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';

/// État d'une action de formulaire : en cours, échec, réussite.
class ActionState {
  const new({this.isSubmitting = false, this.failure, this.succeeded = false});

  final bool isSubmitting;
  final ApiFailure? failure;
  final bool succeeded;
}

/// Base des contrôleurs d'action (un par écran, `autoDispose`).
///
/// Pendant l'appel `isSubmitting` vaut vrai : les boutons se désactivent, donc
/// pas de double envoi.
abstract class ActionNotifier extends Notifier<ActionState> {
  @override
  ActionState build() => const ActionState();

  /// Exécute [action] ; renvoie `true` si elle réussit. Seules les
  /// [ApiFailure] sont absorbées (affichées par l'écran) : un bug remonte.
  Future<bool> run(Future<void> Function() action) async {
    if (state.isSubmitting) return false;
    state = const ActionState(isSubmitting: true);
    try {
      await action();
      if (ref.mounted) state = const ActionState(succeeded: true);
      return true;
    } on ApiFailure catch (failure) {
      if (ref.mounted) state = ActionState(failure: failure);
      return false;
    }
  }
}
