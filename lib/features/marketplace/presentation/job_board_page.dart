import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/brand_jobs_page.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Missions ouvertes aux candidatures (`/creator/jobs`) : recherche par mot-clé
/// et par métier. Le serveur ne renvoie que les missions ouvertes.
class JobBoardPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<JobBoardPage> createState() => _JobBoardPageState();
}

class _JobBoardPageState extends ConsumerState<JobBoardPage> {
  final _query = TextEditingController();
  JobSearch _search = const JobSearch();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _setSearch({CreativeRole? role}) => setState(
    () => _search = JobSearch(role: role, query: _query.text.trim()),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = jobSearchProvider(_search);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.jobBoardTitle),
        actions: [
          IconButton(
            tooltip: l10n.myApplicationsTitle,
            icon: const Icon(Icons.assignment_turned_in_outlined),
            onPressed: () =>
                unawaited(context.push(AppRoutes.creatorApplications)),
          ),
        ],
      ),
      body: PagedListView<JobView>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyIcon: Icons.search_off_rounded,
        emptyTitle: l10n.jobBoardEmpty,
        emptyMessage: l10n.jobBoardEmptyHint,
        header: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                0,
              ),
              child: TextField(
                controller: _query,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _setSearch(role: _search.role),
                decoration: InputDecoration(
                  labelText: l10n.marketSearchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: IconButton(
                    tooltip: l10n.marketSearchAction,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    onPressed: () => _setSearch(role: _search.role),
                  ),
                ),
              ),
            ),
            FilterChipBar<CreativeRole?>(
              selected: _search.role,
              onSelected: (r) => _setSearch(role: r),
              options: [
                (null, l10n.marketAnyRole),
                for (final r in selectableCreativeRoles)
                  (r, creativeRoleLabel(l10n, r)),
              ],
            ),
          ],
        ),
        itemBuilder: (context, job, index) {
          final id = job.id;
          final mine = job.myApplication?.status;
          return MarketCard(
            index: index,
            title: job.title ?? '',
            badge: mine == null
                ? null
                : StatusBadge(
                    label: applicationStatusLabel(l10n, mine),
                    tone: applicationStatusTone(mine),
                  ),
            subtitle: job.description,
            details: jobCardDetails(context, job),
            onTap: id == null
                ? null
                : () => unawaited(context.push(AppRoutes.creatorJob(id))),
          );
        },
      ),
    );
  }
}
