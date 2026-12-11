import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/profile/data/report_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes signalements et leur état. `autoDispose` : disparaît à la déconnexion.
final FutureProvider<List<ReportView>> myReportsProvider =
    FutureProvider.autoDispose<List<ReportView>>(
      (ref) => ref.watch(reportRepositoryProvider).mine(),
    );
