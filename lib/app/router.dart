import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/role_shell.dart';
import 'package:yougc/app/route_guard.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/features/account/presentation/account_page.dart';
import 'package:yougc/features/admin/presentation/admin_catalog_manage_pages.dart';
import 'package:yougc/features/admin/presentation/admin_catalog_page.dart';
import 'package:yougc/features/admin/presentation/admin_content_pages.dart';
import 'package:yougc/features/admin/presentation/admin_contract_templates_pages.dart';
import 'package:yougc/features/admin/presentation/admin_creators_page.dart';
import 'package:yougc/features/admin/presentation/admin_curated_pages.dart';
import 'package:yougc/features/admin/presentation/admin_dashboard_page.dart';
import 'package:yougc/features/admin/presentation/admin_disputes_page.dart';
import 'package:yougc/features/admin/presentation/admin_moderation_pages.dart';
import 'package:yougc/features/admin/presentation/admin_more_page.dart';
import 'package:yougc/features/admin/presentation/admin_payments_page.dart';
import 'package:yougc/features/admin/presentation/admin_settings_page.dart';
import 'package:yougc/features/admin/presentation/admin_testimonials_pages.dart';
import 'package:yougc/features/admin/presentation/admin_users_pages.dart';
import 'package:yougc/features/agency/presentation/agency_edit_page.dart';
import 'package:yougc/features/agency/presentation/agency_invite_page.dart';
import 'package:yougc/features/agency/presentation/agency_page.dart';
import 'package:yougc/features/agency/presentation/agency_payouts_page.dart';
import 'package:yougc/features/agency/presentation/agency_shares_page.dart';
import 'package:yougc/features/auth/application/session_controller.dart';
import 'package:yougc/features/auth/presentation/forgot_password_page.dart';
import 'package:yougc/features/auth/presentation/login_page.dart';
import 'package:yougc/features/auth/presentation/register_page.dart';
import 'package:yougc/features/auth/presentation/reset_password_page.dart';
import 'package:yougc/features/auth/presentation/settings_page.dart';
import 'package:yougc/features/auth/presentation/splash_page.dart';
import 'package:yougc/features/auth/presentation/verify_email_page.dart';
import 'package:yougc/features/booking/presentation/booking_detail_page.dart';
import 'package:yougc/features/booking/presentation/bookings_page.dart';
import 'package:yougc/features/booking/presentation/invitations_page.dart';
import 'package:yougc/features/brand_public/presentation/brand_public_page.dart';
import 'package:yougc/features/brief/presentation/brief_wizard_page.dart';
import 'package:yougc/features/catalog/presentation/catalog_page.dart';
import 'package:yougc/features/chat/presentation/chat_list_page.dart';
import 'package:yougc/features/chat/presentation/chat_page.dart';
import 'package:yougc/features/collections/presentation/creator_collections_page.dart';
import 'package:yougc/features/collections/presentation/creator_list_page.dart';
import 'package:yougc/features/content/presentation/content_detail_page.dart';
import 'package:yougc/features/content/presentation/help_page.dart';
import 'package:yougc/features/content/presentation/resources_page.dart';
import 'package:yougc/features/content/presentation/welcome_page.dart';
import 'package:yougc/features/contracts/presentation/contract_form_page.dart';
import 'package:yougc/features/contracts/presentation/contract_page.dart';
import 'package:yougc/features/contracts/presentation/contracts_page.dart';
import 'package:yougc/features/delivery/presentation/deliver_page.dart';
import 'package:yougc/features/delivery/presentation/deliveries_page.dart';
import 'package:yougc/features/earnings/presentation/earnings_page.dart';
import 'package:yougc/features/enrichment/presentation/enrichment_edit_page.dart';
import 'package:yougc/features/gratuity/presentation/gratuity_page.dart';
import 'package:yougc/features/home/presentation/brand_home_page.dart';
import 'package:yougc/features/home/presentation/creator_home_page.dart';
import 'package:yougc/features/invoices/presentation/billing_profile_page.dart';
import 'package:yougc/features/invoices/presentation/invoices_page.dart';
import 'package:yougc/features/marketplace/presentation/brand_job_detail_page.dart';
import 'package:yougc/features/marketplace/presentation/brand_jobs_page.dart';
import 'package:yougc/features/marketplace/presentation/creator_job_detail_page.dart';
import 'package:yougc/features/marketplace/presentation/gig_detail_page.dart';
import 'package:yougc/features/marketplace/presentation/gig_form_page.dart';
import 'package:yougc/features/marketplace/presentation/gigs_browse_page.dart';
import 'package:yougc/features/marketplace/presentation/job_board_page.dart';
import 'package:yougc/features/marketplace/presentation/job_form_page.dart';
import 'package:yougc/features/marketplace/presentation/my_applications_page.dart';
import 'package:yougc/features/marketplace/presentation/my_gigs_page.dart';
import 'package:yougc/features/marketplace/presentation/quote_detail_page.dart';
import 'package:yougc/features/marketplace/presentation/quote_request_page.dart';
import 'package:yougc/features/marketplace/presentation/quotes_page.dart';
import 'package:yougc/features/matching/presentation/creator_search_page.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/matching/presentation/team_build_page.dart';
import 'package:yougc/features/meetings/presentation/calendar_page.dart';
import 'package:yougc/features/meetings/presentation/meetings_page.dart';
import 'package:yougc/features/notifications/presentation/notification_preferences_page.dart';
import 'package:yougc/features/notifications/presentation/notifications_page.dart';
import 'package:yougc/features/payment/presentation/payout_page.dart';
import 'package:yougc/features/performance/presentation/performance_page.dart';
import 'package:yougc/features/profile/presentation/availability_page.dart';
import 'package:yougc/features/profile/presentation/brand_profile_page.dart';
import 'package:yougc/features/profile/presentation/creator_profile_edit_page.dart';
import 'package:yougc/features/profile/presentation/creator_profile_page.dart';
import 'package:yougc/features/profile/presentation/creator_public_page.dart';
import 'package:yougc/features/profile/presentation/my_reports_page.dart';
import 'package:yougc/features/profile/presentation/portfolio_page.dart';
import 'package:yougc/features/project/presentation/milestone_page.dart';
import 'package:yougc/features/project/presentation/project_board_page.dart';
import 'package:yougc/features/project_files/presentation/project_file_page.dart';
import 'package:yougc/features/project_files/presentation/project_files_page.dart';
import 'package:yougc/features/retainer/presentation/retainer_detail_page.dart';
import 'package:yougc/features/retainer/presentation/retainer_form_page.dart';
import 'package:yougc/features/retainer/presentation/retainers_page.dart';
import 'package:yougc/features/review/presentation/review_page.dart';
import 'package:yougc/features/rewards/presentation/admin_rewards_pages.dart';
import 'package:yougc/features/rewards/presentation/rewards_page.dart';
import 'package:yougc/features/subscription/presentation/admin_subscription_pages.dart';
import 'package:yougc/features/subscription/presentation/subscription_page.dart';
import 'package:yougc/features/support/presentation/admin_support_page.dart';
import 'package:yougc/features/support/presentation/support_new_page.dart';
import 'package:yougc/features/support/presentation/support_page.dart';
import 'package:yougc/features/support/presentation/support_ticket_page.dart';
import 'package:yougc/features/ugc/presentation/campaign_brief_page.dart';
import 'package:yougc/features/ugc/presentation/campaign_contents_page.dart';
import 'package:yougc/features/ugc/presentation/campaign_dashboard_page.dart';
import 'package:yougc/features/ugc/presentation/campaign_insights_page.dart';
import 'package:yougc/features/ugc/presentation/campaign_wizard_page.dart';
import 'package:yougc/features/ugc/presentation/campaigns_page.dart';
import 'package:yougc/features/ugc/presentation/offer_detail_page.dart';
import 'package:yougc/features/ugc/presentation/offers_page.dart';
import 'package:yougc/features/ugc/presentation/shortlist_page.dart';
import 'package:yougc/features/ugc/presentation/ugc_profile_page.dart';
import 'package:yougc/features/wallet/presentation/admin_withdrawals_page.dart';
import 'package:yougc/features/wallet/presentation/wallet_history_page.dart';
import 'package:yougc/features/wallet/presentation/wallet_page.dart';
import 'package:yougc_api/yougc_api.dart' show ContentKind;

/// Un visiteur sans compte arrive d'abord sur l'accueil public (web seulement :
/// sur mobile, l'application s'ouvre sur la connexion). Surchargeable en test.
final Provider<bool> landingFirstProvider = Provider<bool>((ref) => kIsWeb);

/// Routeur de l'application, redirigé par la session et le rôle.
final routerProvider = Provider<GoRouter>((ref) {
  final landingFirst = ref.watch(landingFirstProvider);
  // Réévalue les redirections à chaque changement de session.
  final refresh = ValueNotifier<int>(0);
  ref
    ..listen(sessionProvider, (_, _) => refresh.value++)
    ..onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => redirectForSession(
      ref.read(sessionProvider),
      state.uri.path,
      landingFirst: landingFirst,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: AppRoutes.support,
        builder: (context, state) => const SupportPage(),
      ),
      GoRoute(
        path: AppRoutes.supportNew,
        builder: (context, state) => SupportNewPage(
          category: state.uri.queryParameters['category'],
          bookingId: state.uri.queryParameters['booking'],
        ),
      ),
      GoRoute(
        path: AppRoutes.supportTicketPattern,
        builder: (context, state) =>
            SupportTicketPage(ticketId: state.pathParameters['ticketId'] ?? ''),
      ),
      GoRoute(
        path: AppRoutes.help,
        builder: (context, state) => const HelpPage(),
      ),
      GoRoute(
        path: AppRoutes.resources,
        builder: (context, state) => const ResourcesPage(),
      ),
      GoRoute(
        path: AppRoutes.resourcePattern,
        builder: (context, state) => ContentDetailPage(
          kind: ContentKind.ARTICLE,
          slug: state.pathParameters['slug'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.legalPattern,
        builder: (context, state) => ContentDetailPage(
          kind: ContentKind.LEGAL,
          slug: state.pathParameters['slug'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.rolePagePattern,
        builder: (context, state) => ContentDetailPage(
          kind: ContentKind.ROLE_PAGE,
          slug: state.pathParameters['slug'] ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => RegisterPage(
          initialType: state.uri.queryParameters[AppRoutes.registerTypeParam],
        ),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (context, state) => VerifyEmailPage(
          token: state.uri.queryParameters['token'],
          email: state.extra is String ? state.extra! as String : null,
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) =>
            ResetPasswordPage(token: state.uri.queryParameters['token']),
      ),
      // Espace connecté : une coque, dont la navigation dépend du rôle.
      ShellRoute(
        builder: (context, state, child) {
          final session = ref.read(sessionProvider);
          if (session is! SessionSignedIn) return child;
          return RoleShell(
            role: session.user.role,
            location: state.uri.path,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.brand,
            builder: (context, state) => const BrandHomePage(),
          ),
          GoRoute(
            path: AppRoutes.creator,
            builder: (context, state) => const CreatorHomePage(),
          ),
          GoRoute(
            path: AppRoutes.admin,
            builder: (context, state) => const AdminDashboardPage(),
          ),
          GoRoute(
            path: AppRoutes.adminCreators,
            builder: (context, state) => const AdminCreatorsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminPayments,
            builder: (context, state) => const AdminPaymentsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminDisputes,
            builder: (context, state) => const AdminDisputesPage(),
          ),
          GoRoute(
            path: AppRoutes.adminMore,
            builder: (context, state) => const AdminMorePage(),
          ),
          GoRoute(
            path: AppRoutes.adminCurated,
            builder: (context, state) => const AdminCuratedPage(),
          ),
          GoRoute(
            path: AppRoutes.adminCuratedTeamPattern,
            builder: (context, state) =>
                AdminCuratedTeamPage(briefId: state.pathParameters['briefId']!),
          ),
          GoRoute(
            path: AppRoutes.adminCatalog,
            builder: (context, state) => const AdminCatalogPage(),
          ),
          GoRoute(
            path: AppRoutes.adminSettings,
            builder: (context, state) => const AdminSettingsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminReports,
            builder: (context, state) => const AdminReportsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminFiles,
            builder: (context, state) => const AdminFilesPage(),
          ),
          GoRoute(
            path: AppRoutes.adminWithdrawals,
            builder: (context, state) => const AdminWithdrawalsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminInvoices,
            builder: (context, state) => const InvoicesPage(admin: true),
          ),
          GoRoute(
            path: AppRoutes.adminContractTemplates,
            builder: (context, state) => const AdminContractTemplatesPage(),
          ),
          GoRoute(
            path: AppRoutes.adminContractTemplateNew,
            builder: (context, state) => const AdminContractTemplateFormPage(),
          ),
          GoRoute(
            path: AppRoutes.adminContractTemplatePattern,
            builder: (context, state) => AdminContractTemplateFormPage(
              templateId: state.pathParameters['templateId'],
            ),
          ),
          GoRoute(
            path: AppRoutes.adminSupport,
            builder: (context, state) => const AdminSupportPage(),
          ),
          GoRoute(
            path: AppRoutes.adminTestimonials,
            builder: (context, state) => const AdminTestimonialsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminTestimonialNew,
            builder: (context, state) => const AdminTestimonialFormPage(),
          ),
          GoRoute(
            path: AppRoutes.adminTestimonialPattern,
            builder: (context, state) => AdminTestimonialFormPage(
              testimonialId: state.pathParameters['testimonialId'],
            ),
          ),
          GoRoute(
            path: AppRoutes.adminContent,
            builder: (context, state) => const AdminContentPage(),
          ),
          GoRoute(
            path: AppRoutes.adminContentNew,
            builder: (context, state) => const AdminContentFormPage(),
          ),
          GoRoute(
            path: AppRoutes.adminContentPattern,
            builder: (context, state) =>
                AdminContentFormPage(pageId: state.pathParameters['pageId']),
          ),
          GoRoute(
            path: AppRoutes.adminPlans,
            builder: (context, state) => const AdminPlansPage(),
          ),
          GoRoute(
            path: AppRoutes.adminPlanNew,
            builder: (context, state) => const AdminPlanFormPage(),
          ),
          GoRoute(
            path: AppRoutes.adminPlanPattern,
            builder: (context, state) =>
                AdminPlanFormPage(planId: state.pathParameters['planId']),
          ),
          GoRoute(
            path: AppRoutes.adminTypes,
            builder: (context, state) => const AdminProductionTypesPage(),
          ),
          GoRoute(
            path: AppRoutes.adminTypeNew,
            builder: (context, state) => const AdminProductionTypeFormPage(),
          ),
          GoRoute(
            path: AppRoutes.adminTypePattern,
            builder: (context, state) => AdminProductionTypeFormPage(
              typeId: state.pathParameters['typeId'],
            ),
          ),
          GoRoute(
            path: AppRoutes.adminSizes,
            builder: (context, state) => const AdminCampaignSizesPage(),
          ),
          GoRoute(
            path: AppRoutes.adminSizePattern,
            builder: (context, state) => AdminCampaignSizeFormPage(
              sizeId: state.pathParameters['sizeId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.adminUsers,
            builder: (context, state) => const AdminUsersPage(),
          ),
          GoRoute(
            path: AppRoutes.adminUserPattern,
            builder: (context, state) =>
                AdminUserDetailPage(userId: state.pathParameters['userId']!),
          ),
          GoRoute(
            path: AppRoutes.adminTeam,
            builder: (context, state) => const AdminTeamPage(),
          ),
          GoRoute(
            path: AppRoutes.adminTeamNew,
            builder: (context, state) => const AdminTeamFormPage(),
          ),
          GoRoute(
            path: AppRoutes.adminPromos,
            builder: (context, state) => const AdminPromosPage(),
          ),
          GoRoute(
            path: AppRoutes.adminPromoNew,
            builder: (context, state) => const AdminPromoFormPage(),
          ),
          GoRoute(
            path: AppRoutes.adminPromoPattern,
            builder: (context, state) =>
                AdminPromoFormPage(promoId: state.pathParameters['promoId']),
          ),
          GoRoute(
            path: AppRoutes.adminReferrals,
            builder: (context, state) => const AdminReferralsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminSubscriptions,
            builder: (context, state) => const AdminSubscriptionsPage(),
          ),
          GoRoute(
            path: AppRoutes.adminAudit,
            builder: (context, state) => const AdminAuditPage(),
          ),
          GoRoute(
            path: AppRoutes.brandProfile,
            builder: (context, state) => const BrandProfilePage(),
          ),
          GoRoute(
            path: AppRoutes.brandCatalog,
            builder: (context, state) => const CatalogPage(),
          ),
          GoRoute(
            path: AppRoutes.brandBriefNew,
            builder: (context, state) => BriefWizardPage(
              initialTypeId: state.uri.queryParameters['type'],
            ),
          ),
          GoRoute(
            path: AppRoutes.brandBriefEditPattern,
            builder: (context, state) =>
                BriefWizardPage(briefId: state.pathParameters['id']),
          ),
          GoRoute(
            path: AppRoutes.brandBriefProposalsPattern,
            builder: (context, state) =>
                ProposalsPage(briefId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandBriefBuildPattern,
            builder: (context, state) =>
                TeamBuildPage(briefId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandUgc,
            builder: (context, state) => const CampaignsPage(),
          ),
          GoRoute(
            path: AppRoutes.brandUgcNew,
            builder: (context, state) => const CampaignWizardPage(),
          ),
          GoRoute(
            path: AppRoutes.brandUgcEditPattern,
            builder: (context, state) =>
                CampaignWizardPage(campaignId: state.pathParameters['id']),
          ),
          GoRoute(
            path: AppRoutes.brandUgcBriefPattern,
            builder: (context, state) =>
                CampaignBriefPage(campaignId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandUgcShortlistPattern,
            builder: (context, state) =>
                ShortlistPage(campaignId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandUgcInsightsPattern,
            builder: (context, state) =>
                CampaignInsightsPage(campaignId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandUgcContentsPattern,
            builder: (context, state) => CampaignContentsPage(
              campaignId: state.pathParameters['id']!,
              campaignCreatorId: state.pathParameters['ccId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.brandUgcCampaignPattern,
            builder: (context, state) =>
                CampaignDashboardPage(campaignId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorUgcProfile,
            builder: (context, state) => const UgcProfilePage(),
          ),
          GoRoute(
            path: AppRoutes.creatorOffers,
            builder: (context, state) => const OffersPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorOfferPattern,
            builder: (context, state) =>
                OfferDetailPage(campaignCreatorId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandJobs,
            builder: (context, state) => const BrandJobsPage(),
          ),
          GoRoute(
            path: AppRoutes.brandJobNew,
            builder: (context, state) => const JobFormPage(),
          ),
          GoRoute(
            path: AppRoutes.brandJobPattern,
            builder: (context, state) =>
                BrandJobDetailPage(jobId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandJobEditPattern,
            builder: (context, state) =>
                JobFormPage(jobId: state.pathParameters['id']),
          ),
          GoRoute(
            path: AppRoutes.brandGigs,
            builder: (context, state) => const GigsBrowsePage(),
          ),
          GoRoute(
            path: AppRoutes.brandGigPattern,
            builder: (context, state) =>
                GigDetailPage(gigId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandRewards,
            builder: (context, state) => const RewardsPage(),
          ),
          GoRoute(
            path: AppRoutes.brandPerformance,
            builder: (context, state) => const PerformancePage(brand: true),
          ),
          GoRoute(
            path: AppRoutes.brandSubscription,
            builder: (context, state) => const SubscriptionPage(),
          ),
          GoRoute(
            path: AppRoutes.brandRetainers,
            builder: (context, state) =>
                const RetainersPage(role: AppRole.brand),
          ),
          GoRoute(
            path: AppRoutes.brandRetainerNew,
            builder: (context, state) {
              final creatorId = state.uri.queryParameters['creator'];
              return creatorId == null || creatorId.isEmpty
                  ? const RetainersPage(role: AppRole.brand)
                  : RetainerFormPage(creatorId: creatorId);
            },
          ),
          GoRoute(
            path: AppRoutes.brandRetainerPattern,
            builder: (context, state) => RetainerDetailPage(
              retainerId: state.pathParameters['id']!,
              role: AppRole.brand,
            ),
          ),
          GoRoute(
            path: AppRoutes.brandBookingTipPattern,
            builder: (context, state) =>
                GratuityPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandQuotes,
            builder: (context, state) => const QuotesPage(),
          ),
          GoRoute(
            path: AppRoutes.brandQuoteNew,
            builder: (context, state) {
              final creatorId = state.uri.queryParameters['creator'];
              return creatorId == null || creatorId.isEmpty
                  ? const QuotesPage()
                  : QuoteRequestPage(creatorId: creatorId);
            },
          ),
          GoRoute(
            path: AppRoutes.brandQuotePattern,
            builder: (context, state) =>
                QuoteDetailPage(quoteId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorJobs,
            builder: (context, state) => const JobBoardPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorJobPattern,
            builder: (context, state) =>
                CreatorJobDetailPage(jobId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorApplications,
            builder: (context, state) => const MyApplicationsPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorGigs,
            builder: (context, state) => const MyGigsPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorGigNew,
            builder: (context, state) => const GigFormPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorGigPattern,
            builder: (context, state) =>
                GigDetailPage(gigId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorGigEditPattern,
            builder: (context, state) =>
                GigFormPage(gigId: state.pathParameters['id']),
          ),
          GoRoute(
            path: AppRoutes.creatorAgency,
            builder: (context, state) => const AgencyPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorAgencyInvite,
            builder: (context, state) => const AgencyInvitePage(),
          ),
          GoRoute(
            path: AppRoutes.creatorAgencyShares,
            builder: (context, state) => const AgencySharesPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorAgencyEdit,
            builder: (context, state) => const AgencyEditPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorAgencyPayouts,
            builder: (context, state) => const AgencyPayoutsPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorWallet,
            builder: (context, state) => const WalletPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorWalletHistory,
            builder: (context, state) => const WalletHistoryPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorRetainers,
            builder: (context, state) =>
                const RetainersPage(role: AppRole.creator),
          ),
          GoRoute(
            path: AppRoutes.creatorRetainerPattern,
            builder: (context, state) => RetainerDetailPage(
              retainerId: state.pathParameters['id']!,
              role: AppRole.creator,
            ),
          ),
          GoRoute(
            path: AppRoutes.creatorQuotes,
            builder: (context, state) => const QuotesPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorQuotePattern,
            builder: (context, state) =>
                QuoteDetailPage(quoteId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandBookings,
            builder: (context, state) => const BookingsPage(),
          ),
          GoRoute(
            path: AppRoutes.brandBookingPattern,
            builder: (context, state) =>
                BookingDetailPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandBookingDeliveriesPattern,
            builder: (context, state) =>
                DeliveriesPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandProjectFilesPattern,
            builder: (context, state) =>
                ProjectFilesPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandProjectFilePattern,
            builder: (context, state) => ProjectFilePage(
              bookingId: state.pathParameters['id']!,
              fileId: state.pathParameters['fileId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.creatorProjectFilesPattern,
            builder: (context, state) =>
                ProjectFilesPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorProjectFilePattern,
            builder: (context, state) => ProjectFilePage(
              bookingId: state.pathParameters['id']!,
              fileId: state.pathParameters['fileId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.brandContractsPattern,
            builder: (context, state) =>
                ContractsPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandContractNewPattern,
            builder: (context, state) =>
                ContractFormPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandContractEditPattern,
            builder: (context, state) => ContractFormPage(
              bookingId: state.pathParameters['id']!,
              contractId: state.pathParameters['contractId'],
            ),
          ),
          GoRoute(
            path: AppRoutes.brandContractPattern,
            builder: (context, state) => ContractPage(
              bookingId: state.pathParameters['id']!,
              contractId: state.pathParameters['contractId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.creatorContractsPattern,
            builder: (context, state) =>
                ContractsPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorContractPattern,
            builder: (context, state) => ContractPage(
              bookingId: state.pathParameters['id']!,
              contractId: state.pathParameters['contractId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.brandMeetingsPattern,
            builder: (context, state) =>
                MeetingsPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorMeetingsPattern,
            builder: (context, state) =>
                MeetingsPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandCalendarPattern,
            builder: (context, state) =>
                CalendarPage(bookingId: state.pathParameters['id']),
          ),
          GoRoute(
            path: AppRoutes.creatorCalendarPattern,
            builder: (context, state) =>
                CalendarPage(bookingId: state.pathParameters['id']),
          ),
          GoRoute(
            path: AppRoutes.brandAgenda,
            builder: (context, state) => const CalendarPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorAgenda,
            builder: (context, state) => const CalendarPage(),
          ),
          GoRoute(
            path: AppRoutes.brandBookingProjectPattern,
            builder: (context, state) =>
                ProjectBoardPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandMilestonePattern,
            builder: (context, state) => MilestonePage(
              bookingId: state.pathParameters['id']!,
              milestoneId: state.pathParameters['milestoneId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.creatorBookingProjectPattern,
            builder: (context, state) =>
                ProjectBoardPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorMilestonePattern,
            builder: (context, state) => MilestonePage(
              bookingId: state.pathParameters['id']!,
              milestoneId: state.pathParameters['milestoneId']!,
            ),
          ),
          GoRoute(
            path: AppRoutes.brandBookingReviewPattern,
            builder: (context, state) =>
                ReviewPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorBookingDeliverPattern,
            builder: (context, state) =>
                DeliverPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorBookingReviewPattern,
            builder: (context, state) =>
                ReviewPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorBookings,
            builder: (context, state) => const BookingsPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorBookingPattern,
            builder: (context, state) =>
                BookingDetailPage(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorInvitations,
            builder: (context, state) => const InvitationsPage(),
          ),
          GoRoute(
            path: AppRoutes.chat,
            builder: (context, state) => const ChatListPage(),
          ),
          GoRoute(
            path: AppRoutes.chatPattern,
            builder: (context, state) =>
                ChatPage(conversationId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.notifications,
            builder: (context, state) => const NotificationsPage(),
          ),
          GoRoute(
            path: AppRoutes.brandCreators,
            builder: (context, state) => const CreatorSearchPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorProfile,
            builder: (context, state) => const CreatorProfilePage(),
          ),
          GoRoute(
            path: AppRoutes.creatorProfileEdit,
            builder: (context, state) => const CreatorProfileEditPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorPortfolio,
            builder: (context, state) => const PortfolioPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorAvailability,
            builder: (context, state) => const AvailabilityPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorPayout,
            builder: (context, state) => const PayoutPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorPerformance,
            builder: (context, state) => const PerformancePage(brand: false),
          ),
          GoRoute(
            path: AppRoutes.creatorEarnings,
            builder: (context, state) => const EarningsPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorInvoices,
            builder: (context, state) => const InvoicesPage(),
          ),
          GoRoute(
            path: AppRoutes.creatorBilling,
            builder: (context, state) => const BillingProfilePage(),
          ),
          GoRoute(
            path: AppRoutes.creatorEnrichment,
            builder: (context, state) => const EnrichmentEditPage(),
          ),
          GoRoute(
            path: AppRoutes.brandCollections,
            builder: (context, state) => const CreatorCollectionsPage(),
          ),
          GoRoute(
            path: AppRoutes.brandCreatorListPattern,
            builder: (context, state) =>
                CreatorListPage(listId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.brandPublicPattern,
            builder: (context, state) =>
                BrandPublicPage(brandId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.creatorPublicPattern,
            builder: (context, state) =>
                CreatorPublicPage(creatorId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: AppRoutes.settingsAccount,
            builder: (context, state) => const AccountPage(),
          ),
          GoRoute(
            path: AppRoutes.settingsReports,
            builder: (context, state) => const MyReportsPage(),
          ),
          GoRoute(
            path: AppRoutes.settingsNotifications,
            builder: (context, state) => const NotificationPreferencesPage(),
          ),
          GoRoute(
            path: AppRoutes.settings,
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
