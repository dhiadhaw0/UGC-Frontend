import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/data/creator_profile_repository.dart';

enum PortfolioUploadStatus { queued, uploading, failed }

/// Un fichier en cours d'ajout au portfolio.
class PortfolioUpload {
  const new({
    required this.id,
    required this.source,
    this.status = PortfolioUploadStatus.queued,
    this.progress = 0,
    this.error,
  });

  final int id;
  final UploadSource source;
  final PortfolioUploadStatus status;

  /// Fraction envoyée, de 0 à 1.
  final double progress;

  /// [UploadFailure] ou [ApiFailure] si [status] est `failed`.
  final Object? error;

  PortfolioUpload copyWith({
    PortfolioUploadStatus? status,
    double? progress,
    Object? error,
    bool clearError = false,
  }) => PortfolioUpload(
    id: id,
    source: source,
    status: status ?? this.status,
    progress: progress ?? this.progress,
    error: clearError ? null : (error ?? this.error),
  );
}

/// Ajouts au portfolio : file d'attente, **un envoi à la fois**, avec
/// progression, annulation et reprise manuelle.
///
/// Quitter l'écran annule les envois en cours (le contrôleur est `autoDispose`).
class PortfolioController extends Notifier<List<PortfolioUpload>> {
  final Map<int, CancelToken> _tokens = {};
  int _nextId = 0;
  bool _running = false;

  @override
  List<PortfolioUpload> build() {
    ref.onDispose(() {
      for (final token in _tokens.values) {
        token.cancel();
      }
      _tokens.clear();
    });
    return const [];
  }

  /// Ajoute des fichiers à la file ; chacun est validé (type, taille) avant
  /// tout appel réseau.
  void add(List<UploadSource> sources) {
    if (sources.isEmpty) return;
    state = [
      ...state,
      for (final source in sources)
        PortfolioUpload(id: _nextId++, source: source),
    ];
    unawaited(_pump());
  }

  /// Annule un envoi (en cours ou en attente) et le retire de la liste.
  void cancel(int id) {
    _tokens[id]?.cancel();
    state = [
      for (final u in state)
        if (u.id != id) u,
    ];
  }

  /// Relance un envoi échoué depuis le début (nouvelle URL signée).
  void retry(int id) {
    state = [
      for (final u in state)
        if (u.id == id)
          u.copyWith(
            status: PortfolioUploadStatus.queued,
            progress: 0,
            clearError: true,
          )
        else
          u,
    ];
    unawaited(_pump());
  }

  /// Retire un envoi échoué de la liste.
  void dismiss(int id) => cancel(id);

  void _update(int id, PortfolioUpload Function(PortfolioUpload) change) {
    if (!ref.mounted) return;
    state = [
      for (final u in state)
        if (u.id == id) change(u) else u,
    ];
  }

  Future<void> _pump() async {
    if (_running) return;
    _running = true;
    try {
      while (ref.mounted) {
        PortfolioUpload? next;
        for (final u in state) {
          if (u.status == PortfolioUploadStatus.queued) {
            next = u;
            break;
          }
        }
        if (next == null) return;
        await _send(next);
      }
    } finally {
      _running = false;
    }
  }

  Future<void> _send(PortfolioUpload upload) async {
    final id = upload.id;
    final token = _tokens[id] = CancelToken();
    _update(id, (u) => u.copyWith(status: PortfolioUploadStatus.uploading));
    final repository = ref.read(creatorProfileRepositoryProvider);
    try {
      await ref
          .read(uploadServiceProvider)
          .upload<void>(
            source: upload.source,
            cancelToken: token,
            presign: repository.presignPortfolio,
            confirm: (key) => repository.addPortfolioItem(
              key,
              title: _titleOf(upload.source.name),
            ),
            onProgress: (p) => _update(id, (u) => u.copyWith(progress: p)),
          );
      if (!ref.mounted) return;
      state = [
        for (final u in state)
          if (u.id != id) u,
      ];
      // Le serveur est la source de vérité : on relit le portfolio.
      ref.invalidate(ownCreatorProfileProvider);
    } on UploadFailure catch (failure) {
      if (failure.isCancelled) return; // retiré par cancel()
      _update(
        id,
        (u) => u.copyWith(status: PortfolioUploadStatus.failed, error: failure),
      );
    } on ApiFailure catch (failure) {
      _update(
        id,
        (u) => u.copyWith(status: PortfolioUploadStatus.failed, error: failure),
      );
    } finally {
      _tokens.remove(id);
    }
  }

  /// Titre par défaut : le nom du fichier sans extension.
  static String _titleOf(String name) {
    final dot = name.lastIndexOf('.');
    final base = dot > 0 ? name.substring(0, dot) : name;
    return base.length > 200 ? base.substring(0, 200) : base;
  }
}

final NotifierProvider<PortfolioController, List<PortfolioUpload>>
portfolioControllerProvider =
    NotifierProvider.autoDispose<PortfolioController, List<PortfolioUpload>>(
      PortfolioController.new,
    );

/// Suppression d'un élément du portfolio.
class DeletePortfolioItemController extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  /// `true` si l'élément a été supprimé ; en cas d'échec lève [ApiFailure].
  Future<void> delete(String itemId) async {
    state = {...state, itemId};
    try {
      await ref
          .read(creatorProfileRepositoryProvider)
          .deletePortfolioItem(itemId);
      ref.invalidate(ownCreatorProfileProvider);
    } finally {
      if (ref.mounted) state = {...state}..remove(itemId);
    }
  }
}

final NotifierProvider<DeletePortfolioItemController, Set<String>>
deletePortfolioItemProvider =
    NotifierProvider.autoDispose<DeletePortfolioItemController, Set<String>>(
      DeletePortfolioItemController.new,
    );
