import 'package:yougc/core/errors/api_failure.dart';

/// Liste paginée côté serveur (`?page=&size=`, pages numérotées depuis 0).
class Paged<T> {
  const new({
    required this.items,
    required this.page,
    required this.totalPages,
    required this.totalElements,
    this.isLoadingMore = false,
    this.loadMoreFailure,
  });

  const new empty()
    : items = const [],
      page = 0,
      totalPages = 0,
      totalElements = 0,
      isLoadingMore = false,
      loadMoreFailure = null;

  final List<T> items;

  /// Dernière page chargée.
  final int page;
  final int totalPages;
  final int totalElements;
  final bool isLoadingMore;

  /// Échec du chargement de la page suivante : la liste déjà chargée reste
  /// affichée, avec « Réessayer » en bas.
  final ApiFailure? loadMoreFailure;

  bool get hasMore => page + 1 < totalPages;

  Paged<T> copyWith({
    List<T>? items,
    int? page,
    int? totalPages,
    int? totalElements,
    bool? isLoadingMore,
    ApiFailure? loadMoreFailure,
    bool clearFailure = false,
  }) => Paged<T>(
    items: items ?? this.items,
    page: page ?? this.page,
    totalPages: totalPages ?? this.totalPages,
    totalElements: totalElements ?? this.totalElements,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    loadMoreFailure: clearFailure
        ? null
        : (loadMoreFailure ?? this.loadMoreFailure),
  );
}

/// Une page renvoyée par le serveur.
class PageChunk<T> {
  const new({
    required this.items,
    required this.page,
    required this.totalPages,
    required this.totalElements,
  });

  final List<T> items;
  final int page;
  final int totalPages;
  final int totalElements;
}
