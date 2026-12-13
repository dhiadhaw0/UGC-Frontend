import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/home/data/brand_home_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Synthèse de l'accueil de la marque connectée. `autoDispose` : disparaît à
/// la déconnexion.
final FutureProvider<BrandHomeView> brandHomeProvider =
    FutureProvider.autoDispose<BrandHomeView>(
      (ref) => ref.watch(brandHomeRepositoryProvider).home(),
    );

/// Heure courante, surchargeable en test (compte à rebours de l'échéance).
final Provider<DateTime Function()> homeClockProvider =
    Provider<DateTime Function()>((ref) => DateTime.now);
