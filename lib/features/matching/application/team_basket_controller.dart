import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/matching/data/matching_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Membre du panier : un créateur et le rôle pour lequel on le choisit.
class BasketEntry {
  const new({
    required this.creatorId,
    required this.role,
    required this.displayName,
    this.rate,
    this.currency,
  });

  final String creatorId;
  final CreativeRole role;
  final String displayName;

  /// Tarif **renvoyé par le serveur** (absent tant que le panier n'a pas été
  /// enregistré avec ce membre).
  final num? rate;
  final String? currency;

  bool sameSlot(String creatorId, CreativeRole role) =>
      this.creatorId == creatorId && this.role == role;
}

class BasketState {
  const new({
    this.entries = const [],
    this.server,
    this.isSyncing = false,
    this.failure,
    this.isLoaded = false,
  });

  final List<BasketEntry> entries;

  /// Dernière réponse du serveur : équipe, **total**, **reste du budget** et
  /// `withinBudget`. L'app n'additionne jamais les tarifs elle-même.
  final BasketView? server;
  final bool isSyncing;
  final ApiFailure? failure;
  final bool isLoaded;

  bool contains(String creatorId, CreativeRole role) =>
      entries.any((e) => e.sameSlot(creatorId, role));

  /// Le panier peut être validé : non vide, enregistré, à jour, dans le budget.
  bool get canValidate =>
      entries.isNotEmpty &&
      !isSyncing &&
      failure == null &&
      server?.withinBudget == true &&
      server?.team?.id != null;

  BasketState copyWith({
    List<BasketEntry>? entries,
    BasketView? server,
    bool clearServer = false,
    bool? isSyncing,
    ApiFailure? failure,
    bool clearFailure = false,
    bool? isLoaded,
  }) => BasketState(
    entries: entries ?? this.entries,
    server: clearServer ? null : (server ?? this.server),
    isSyncing: isSyncing ?? this.isSyncing,
    failure: clearFailure ? null : (failure ?? this.failure),
    isLoaded: isLoaded ?? this.isLoaded,
  );
}

/// Panier « Construire mon équipe » (mode BUILD).
///
/// Chaque modification est enregistrée (`POST /briefs/{id}/team`) pour obtenir
/// le **total en direct** calculé par le serveur. Les envois sont sérialisés :
/// pendant qu'un enregistrement est en cours, les modifications suivantes sont
/// regroupées et envoyées ensuite en un seul appel (le dernier état gagne).
///
/// Limites du backend : 1 à 8 membres ; un panier vide ne peut pas être
/// enregistré (l'ancien reste côté serveur jusqu'au prochain ajout).
class TeamBasketController extends Notifier<BasketState> {
  new(this.briefId);

  final String briefId;

  /// Dernier panier accepté par le serveur (pour revenir en arrière en cas de
  /// refus).
  List<BasketEntry> _confirmed = const [];
  bool _syncing = false;
  bool _dirty = false;

  /// Nombre maximal de membres (règle du backend).
  static const int maxMembers = 8;

  MatchingRepository get _repository => ref.read(matchingRepositoryProvider);

  @override
  BasketState build() {
    unawaited(Future.microtask(_load));
    return const BasketState();
  }

  /// Reprend le panier déjà enregistré côté serveur (équipe en attente).
  Future<void> _load() async {
    try {
      final teams = await _repository.suggestedTeams(briefId);
      TeamView? basket;
      for (final t in teams) {
        if (t.status == ProposalStatus.PENDING) basket = t;
      }
      final entries = [
        for (final m in basket?.members ?? const <TeamMemberView>[])
          if (m.creatorId != null && m.role != null)
            BasketEntry(
              creatorId: m.creatorId!,
              role: m.role!,
              displayName: m.displayName ?? '',
              rate: m.rate,
              currency: basket?.currency,
            ),
      ];
      if (!ref.mounted) return;
      _confirmed = entries;
      state = BasketState(entries: entries, isLoaded: true);
      // Total et reste du budget faisant foi : on relit côté serveur.
      if (entries.isNotEmpty) await _sync();
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = BasketState(failure: failure, isLoaded: true);
      }
    }
  }

  /// Ajoute un créateur pour un rôle (sans effet s'il y est déjà, ou si le
  /// panier est plein).
  void add({
    required String creatorId,
    required CreativeRole role,
    required String displayName,
  }) {
    if (state.contains(creatorId, role) || state.entries.length >= maxMembers) {
      return;
    }
    state = state.copyWith(
      entries: [
        ...state.entries,
        BasketEntry(creatorId: creatorId, role: role, displayName: displayName),
      ],
      clearFailure: true,
    );
    unawaited(_sync());
  }

  void remove(String creatorId, CreativeRole role) {
    state = state.copyWith(
      entries: [
        for (final e in state.entries)
          if (!e.sameSlot(creatorId, role)) e,
      ],
      clearFailure: true,
    );
    unawaited(_sync());
  }

  Future<void> _sync() async {
    if (state.entries.isEmpty) {
      // Rien à enregistrer : le serveur refuse un panier vide.
      state = state.copyWith(clearServer: true, isSyncing: false);
      return;
    }
    if (_syncing) {
      _dirty = true;
      return;
    }
    _syncing = true;
    try {
      do {
        _dirty = false;
        final sent = state.entries;
        state = state.copyWith(isSyncing: true, clearFailure: true);
        try {
          final basket = await _repository.saveBasket(briefId, [
            for (final e in sent)
              MemberSelection(creatorId: e.creatorId, role: e.role),
          ]);
          if (!ref.mounted) return;
          final byKey = {
            for (final m in basket.team?.members ?? const <TeamMemberView>[])
              '${m.creatorId}/${m.role}': m,
          };
          // Les tarifs affichés sont ceux du serveur.
          final confirmed = [
            for (final e in sent)
              BasketEntry(
                creatorId: e.creatorId,
                role: e.role,
                displayName: e.displayName,
                rate: byKey['${e.creatorId}/${e.role}']?.rate,
                currency: basket.team?.currency,
              ),
          ];
          _confirmed = confirmed;
          // Les modifications faites pendant l'appel sont conservées.
          final latest = state.entries;
          final unchanged = _sameSlots(latest, sent);
          state = state.copyWith(
            entries: unchanged
                ? confirmed
                : [
                    for (final e in latest)
                      confirmed.firstWhere(
                        (c) => c.sameSlot(e.creatorId, e.role),
                        orElse: () => e,
                      ),
                  ],
            server: basket,
            isSyncing: _dirty,
          );
        } on ApiFailure catch (failure) {
          if (!ref.mounted) return;
          // Refus (créateur indisponible, panier trop grand…) : on revient au
          // dernier panier accepté et on explique pourquoi.
          _dirty = false;
          state = state.copyWith(
            entries: _confirmed,
            isSyncing: false,
            failure: failure,
          );
        }
      } while (_dirty && ref.mounted);
    } finally {
      _syncing = false;
    }
    if (ref.mounted && state.isSyncing) {
      state = state.copyWith(isSyncing: false);
    }
  }

  static bool _sameSlots(List<BasketEntry> a, List<BasketEntry> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!a[i].sameSlot(b[i].creatorId, b[i].role)) return false;
    }
    return true;
  }
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final teamBasketProvider = NotifierProvider.autoDispose
    .family<TeamBasketController, BasketState, String>(
      TeamBasketController.new,
    );
