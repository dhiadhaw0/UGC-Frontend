import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/brief/data/brief_repository.dart';
import 'package:yougc/features/brief/domain/brief_draft.dart';
import 'package:yougc_api/yougc_api.dart';

/// État de l'assistant : réponses connues du serveur, écran courant, envoi en
/// cours et erreurs.
class BriefWizardState {
  const new({
    required this.draft,
    required this.step,
    this.isSaving = false,
    this.failure,
    this.submitted,
    this.returnToRecap = false,
  });

  final BriefDraft draft;
  final BriefStep step;
  final bool isSaving;

  /// Dernier échec (validation 422 par champ, réseau…). Effacé à l'action
  /// suivante.
  final ApiFailure? failure;

  /// Brief renvoyé par le serveur après soumission (son `status` dit si des
  /// propositions existent déjà).
  final BriefView? submitted;

  /// Une réponse est modifiée depuis le récapitulatif : après
  /// l'enregistrement on y revient au lieu de rejouer les questions suivantes.
  final bool returnToRecap;

  /// Erreurs de champ du serveur.
  List<FieldViolation> get violations => failure?.fieldErrors ?? const [];

  /// Premier message d'erreur serveur d'un écran.
  FieldViolation? violationOn(BriefStep step) {
    for (final v in violations) {
      if (stepOfField(v.field) == step) return v;
    }
    return null;
  }

  BriefWizardState copyWith({
    BriefDraft? draft,
    BriefStep? step,
    bool? isSaving,
    ApiFailure? failure,
    bool clearFailure = false,
    BriefView? submitted,
    bool? returnToRecap,
  }) => BriefWizardState(
    draft: draft ?? this.draft,
    step: step ?? this.step,
    isSaving: isSaving ?? this.isSaving,
    failure: clearFailure ? null : (failure ?? this.failure),
    submitted: submitted ?? this.submitted,
    returnToRecap: returnToRecap ?? this.returnToRecap,
  );
}

/// Smart Brief. Chaque écran **enregistre le brouillon côté serveur** : quitter
/// l'application ne perd rien, et la reprise recommence à la première question
/// sans réponse.
///
/// Particularités du backend :
/// - `PUT /briefs/{id}` **fusionne** : on n'envoie que les champs de l'écran, et
///   une réponse déjà donnée ne peut pas être « vidée » ;
/// - le type de production est donc **figé** une fois le brouillon créé ;
/// - la soumission valide tout (budget minimum, dates futures…) et peut
///   renvoyer plusieurs erreurs `422` par champ : l'écran concerné est rouvert.
class BriefWizardController extends AsyncNotifier<BriefWizardState> {
  new(this.briefId);

  /// `null` : nouveau brief.
  final String? briefId;

  BriefRepository get _repository => ref.read(briefRepositoryProvider);

  @override
  Future<BriefWizardState> build() async {
    final id = briefId;
    if (id == null) {
      return const BriefWizardState(draft: BriefDraft(), step: BriefStep.type);
    }
    final view = await _repository.get(id);
    final draft = BriefDraft.fromView(view);
    return BriefWizardState(draft: draft, step: draft.firstIncompleteStep);
  }

  BriefWizardState get _current => state.requireValue;

  /// Écran précédent (aucun appel réseau : tout est déjà enregistré).
  void back() {
    // Modification depuis le récapitulatif : « Retour » y ramène.
    if (_current.returnToRecap) {
      state = AsyncData(
        _current.copyWith(
          step: BriefStep.recap,
          returnToRecap: false,
          clearFailure: true,
        ),
      );
      return;
    }
    const steps = BriefStep.values;
    final i = steps.indexOf(_current.step);
    if (i <= 0) return;
    // Le type est figé une fois le brouillon créé.
    final previous = steps[i - 1];
    if (previous == BriefStep.type && _current.draft.id != null) return;
    state = AsyncData(_current.copyWith(step: previous, clearFailure: true));
  }

  /// Rouvre un écran (depuis « Modifier » du récapitulatif ou d'une erreur).
  void goTo(BriefStep step) {
    if (step == BriefStep.type && _current.draft.id != null) return;
    // Depuis le récapitulatif (ou après une erreur de soumission) : on y
    // reviendra une fois la réponse corrigée.
    final fromRecap =
        _current.step == BriefStep.recap && step != BriefStep.recap;
    state = AsyncData(
      _current.copyWith(
        step: step,
        clearFailure: true,
        returnToRecap: fromRecap || _current.returnToRecap,
      ),
    );
  }

  Future<bool> _run(Future<BriefWizardState> Function() action) async {
    state = AsyncData(_current.copyWith(isSaving: true, clearFailure: true));
    try {
      final next = await action();
      if (ref.mounted) state = AsyncData(next);
      return true;
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = AsyncData(_current.copyWith(isSaving: false, failure: failure));
      }
      return false;
    }
  }

  /// Crée le brouillon avec le type de production choisi (`POST /briefs`).
  Future<bool> chooseType(String productionTypeId) => _run(() async {
    final view = await _repository.create(
      BriefRequest(productionTypeId: productionTypeId),
    );
    return BriefWizardState(
      draft: BriefDraft.fromView(view),
      step: BriefStep.objective,
    );
  });

  /// Enregistre les réponses d'un écran (`PUT /briefs/{id}`) puis passe à
  /// [next].
  Future<bool> saveStep(BriefRequest answers, {required BriefStep next}) =>
      _run(() async {
        final id = _current.draft.id!;
        final view = await _repository.update(id, answers);
        final backToRecap = _current.returnToRecap;
        return BriefWizardState(
          draft: BriefDraft.fromView(view),
          step: backToRecap ? BriefStep.recap : next,
        );
      });

  /// Choisit le mode de réservation puis soumet le brief.
  ///
  /// Les erreurs `422` listent **tous** les champs invalides ; l'écran du
  /// premier est rouvert via [goTo] depuis le récapitulatif.
  Future<bool> submit(BookingMode mode) => _run(() async {
    final id = _current.draft.id!;
    if (_current.draft.bookingMode != mode) {
      await _repository.update(id, BriefRequest(bookingMode: mode));
    }
    final view = await _repository.submit(id);
    return BriefWizardState(
      draft: BriefDraft.fromView(view),
      step: BriefStep.recap,
      submitted: view,
    );
  });
}

/// `briefId == null` : nouveau brief.
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final briefWizardProvider = AsyncNotifierProvider.autoDispose
    .family<BriefWizardController, BriefWizardState, String?>(
      BriefWizardController.new,
    );
