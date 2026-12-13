import 'package:yougc/core/auth/app_user.dart';

/// Chemins des routes (section 5 du spec).
abstract final class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';

  /// Paramètre de l'inscription qui présélectionne le profil (`brand` ou
  /// `creator`), utilisé par l'accueil public.
  static const String registerTypeParam = 'type';
  static String registerAs({required bool creator}) =>
      '$register?$registerTypeParam=${creator ? 'creator' : 'brand'}';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  static const String brand = '/brand';
  static const String creator = '/creator';
  static const String admin = '/admin';
  static const String settings = '/settings';
  static const String settingsAccount = '/settings/account';
  static const String settingsNotifications = '/settings/notifications';
  static const String settingsReports = '/settings/reports';

  // Admin (web)
  static const String adminCreators = '/admin/creators';
  static const String adminPayments = '/admin/payments';
  static const String adminDisputes = '/admin/disputes';
  static const String adminMore = '/admin/more';
  static const String adminCurated = '/admin/curated';
  static const String adminCuratedTeamPattern = '/admin/curated/:briefId';
  static String adminCuratedTeam(String briefId) => '/admin/curated/$briefId';
  static const String adminCatalog = '/admin/catalog';
  static const String adminSettings = '/admin/settings';
  static const String adminInvoices = '/admin/invoices';
  static const String adminWithdrawals = '/admin/withdrawals';
  static const String adminReports = '/admin/reports';
  static const String adminFiles = '/admin/files';
  static const String adminAudit = '/admin/audit';
  static const String adminContractTemplates = '/admin/contract-templates';
  static const String adminContractTemplateNew =
      '/admin/contract-templates/new';
  static const String adminContractTemplatePattern =
      '/admin/contract-templates/:templateId';
  static String adminContractTemplate(String id) =>
      '/admin/contract-templates/$id';
  static const String support = '/support';
  static const String supportNew = '/support/new';
  static const String supportTicketPattern = '/support/tickets/:ticketId';
  static String supportTicket(String id) => '/support/tickets/$id';

  /// Nouvelle demande, avec sujet et réservation préremplis (médiation).
  static String supportNewFor({String? category, String? bookingId}) => Uri(
    path: supportNew,
    queryParameters: {'category': ?category, 'booking': ?bookingId},
  ).toString();
  static const String adminSupport = '/admin/support';
  static const String adminTestimonials = '/admin/testimonials';
  static const String adminTestimonialNew = '/admin/testimonials/new';
  static const String adminTestimonialPattern =
      '/admin/testimonials/:testimonialId';
  static String adminTestimonial(String id) => '/admin/testimonials/$id';
  static const String adminContent = '/admin/content';
  static const String adminContentNew = '/admin/content/new';
  static const String adminContentPattern = '/admin/content/:pageId';
  static String adminContentPage(String id) => '/admin/content/$id';
  static const String adminPlans = '/admin/subscription-plans';
  static const String adminPlanNew = '/admin/subscription-plans/new';
  static const String adminPlanPattern = '/admin/subscription-plans/:planId';
  static String adminPlan(String id) => '/admin/subscription-plans/$id';
  static const String adminSubscriptions = '/admin/brand-subscriptions';
  static const String adminPromos = '/admin/promo-codes';
  static const String adminPromoNew = '/admin/promo-codes/new';
  static const String adminPromoPattern = '/admin/promo-codes/:promoId';
  static String adminPromo(String id) => '/admin/promo-codes/$id';
  static const String adminReferrals = '/admin/referrals';
  static const String adminUsers = '/admin/users';
  static const String adminUserPattern = '/admin/users/:userId';
  static String adminUser(String id) => '/admin/users/$id';
  static const String adminTypes = '/admin/catalog/types';
  static const String adminTypeNew = '/admin/catalog/types/new';
  static const String adminTypePattern = '/admin/catalog/types/:typeId';
  static String adminType(String id) => '/admin/catalog/types/$id';
  static const String adminSizes = '/admin/catalog/sizes';
  static const String adminSizePattern = '/admin/catalog/sizes/:sizeId';
  static String adminSize(String id) => '/admin/catalog/sizes/$id';
  static const String adminTeam = '/admin/admins';
  static const String adminTeamNew = '/admin/admins/new';

  // Marque
  static const String brandProfile = '/brand/profile';
  static const String brandCatalog = '/brand/catalog';
  static const String brandCreators = '/brand/creators';

  // Marque : production (brief, propositions, équipe, réservation)
  static const String brandBriefNew = '/brand/brief/new';
  static String brandBriefNewWithType(String typeId) =>
      '/brand/brief/new?type=$typeId';
  static const String brandBriefEditPattern = '/brand/brief/:id/edit';
  static String brandBriefEdit(String id) => '/brand/brief/$id/edit';
  static const String brandBriefProposalsPattern = '/brand/brief/:id/teams';
  static String brandBriefProposals(String id) => '/brand/brief/$id/teams';
  static const String brandBriefBuildPattern = '/brand/brief/:id/build';
  static String brandBriefBuild(String id) => '/brand/brief/$id/build';
  static const String brandBookings = '/brand/bookings';
  static const String brandBookingPattern = '/brand/bookings/:id';
  static String brandBooking(String id) => '/brand/bookings/$id';

  // Marque : campagnes UGC
  static const String brandUgc = '/brand/ugc';
  static const String brandUgcNew = '/brand/ugc/new';
  static const String brandUgcCampaignPattern = '/brand/ugc/:id';
  static String brandUgcCampaign(String id) => '/brand/ugc/$id';
  static const String brandUgcEditPattern = '/brand/ugc/:id/edit';
  static String brandUgcEdit(String id) => '/brand/ugc/$id/edit';
  static const String brandUgcBriefPattern = '/brand/ugc/:id/brief';
  static String brandUgcBrief(String id) => '/brand/ugc/$id/brief';
  static const String brandUgcShortlistPattern = '/brand/ugc/:id/shortlist';
  static String brandUgcShortlist(String id) => '/brand/ugc/$id/shortlist';
  static const String brandUgcInsightsPattern = '/brand/ugc/:id/insights';
  static String brandUgcInsights(String id) => '/brand/ugc/$id/insights';
  static const String brandUgcContentsPattern = '/brand/ugc/:id/creators/:ccId';
  static String brandUgcContents(String id, String ccId) =>
      '/brand/ugc/$id/creators/$ccId';

  // Créateur : profil UGC, offres de campagne et contenus
  static const String creatorUgcProfile = '/creator/me/ugc';
  static const String creatorOffers = '/creator/offers';
  static const String creatorOfferPattern = '/creator/offers/:id';
  static String creatorOffer(String ccId) => '/creator/offers/$ccId';

  // Créateur (espace personnel)
  static const String creatorProfile = '/creator/me';
  static const String creatorProfileEdit = '/creator/me/edit';
  static const String creatorPortfolio = '/creator/me/portfolio';
  static const String creatorAvailability = '/creator/me/availability';
  static const String creatorPayout = '/creator/me/payout';
  static const String creatorEarnings = '/creator/me/earnings';
  static const String creatorPerformance = '/creator/me/performance';
  static const String creatorInvoices = '/creator/me/invoices';
  static const String creatorBilling = '/creator/me/billing';
  static const String creatorEnrichment = '/creator/me/enrichment';

  // Créateur : réservations (missions) et invitations
  static const String creatorBookings = '/creator/bookings';
  static const String creatorBookingPattern = '/creator/bookings/:id';
  static String creatorBooking(String id) => '/creator/bookings/$id';

  // Livraison, avis et litige d'une réservation
  static const String brandBookingDeliveriesPattern =
      '/brand/bookings/:id/deliveries';
  static String brandBookingDeliveries(String id) =>
      '/brand/bookings/$id/deliveries';
  static const String creatorBookingDeliverPattern =
      '/creator/bookings/:id/deliver';
  static String creatorBookingDeliver(String id) =>
      '/creator/bookings/$id/deliver';
  static const String brandBookingProjectPattern =
      '/brand/bookings/:id/project';
  static String brandBookingProject(String id) => '/brand/bookings/$id/project';
  static const String brandMilestonePattern =
      '/brand/bookings/:id/project/:milestoneId';
  static String brandMilestone(String id, String milestoneId) =>
      '/brand/bookings/$id/project/$milestoneId';
  static const String creatorBookingProjectPattern =
      '/creator/bookings/:id/project';
  static String creatorBookingProject(String id) =>
      '/creator/bookings/$id/project';
  static const String creatorMilestonePattern =
      '/creator/bookings/:id/project/:milestoneId';
  static String creatorMilestone(String id, String milestoneId) =>
      '/creator/bookings/$id/project/$milestoneId';
  static const String brandProjectFilesPattern =
      '/brand/bookings/:id/project/files';
  static String brandProjectFiles(String id) =>
      '/brand/bookings/$id/project/files';
  static const String brandProjectFilePattern =
      '/brand/bookings/:id/project/files/:fileId';
  static String brandProjectFile(String id, String fileId) =>
      '/brand/bookings/$id/project/files/$fileId';
  static const String creatorProjectFilesPattern =
      '/creator/bookings/:id/project/files';
  static String creatorProjectFiles(String id) =>
      '/creator/bookings/$id/project/files';
  static const String creatorProjectFilePattern =
      '/creator/bookings/:id/project/files/:fileId';
  static String creatorProjectFile(String id, String fileId) =>
      '/creator/bookings/$id/project/files/$fileId';
  static const String brandContractsPattern =
      '/brand/bookings/:id/project/contracts';
  static String brandContracts(String id) =>
      '/brand/bookings/$id/project/contracts';
  static const String brandContractNewPattern =
      '/brand/bookings/:id/project/contracts/new';
  static String brandContractNew(String id) =>
      '/brand/bookings/$id/project/contracts/new';
  static const String brandContractPattern =
      '/brand/bookings/:id/project/contracts/:contractId';
  static String brandContract(String id, String contractId) =>
      '/brand/bookings/$id/project/contracts/$contractId';
  static const String brandContractEditPattern =
      '/brand/bookings/:id/project/contracts/:contractId/edit';
  static String brandContractEdit(String id, String contractId) =>
      '/brand/bookings/$id/project/contracts/$contractId/edit';
  static const String creatorContractsPattern =
      '/creator/bookings/:id/project/contracts';
  static String creatorContracts(String id) =>
      '/creator/bookings/$id/project/contracts';
  static const String creatorContractPattern =
      '/creator/bookings/:id/project/contracts/:contractId';
  static String creatorContract(String id, String contractId) =>
      '/creator/bookings/$id/project/contracts/$contractId';
  static const String brandMeetingsPattern =
      '/brand/bookings/:id/project/meetings';
  static String brandMeetings(String id) =>
      '/brand/bookings/$id/project/meetings';
  static const String creatorMeetingsPattern =
      '/creator/bookings/:id/project/meetings';
  static String creatorMeetings(String id) =>
      '/creator/bookings/$id/project/meetings';
  static const String brandCalendarPattern =
      '/brand/bookings/:id/project/calendar';
  static String brandCalendar(String id) =>
      '/brand/bookings/$id/project/calendar';
  static const String creatorCalendarPattern =
      '/creator/bookings/:id/project/calendar';
  static String creatorCalendar(String id) =>
      '/creator/bookings/$id/project/calendar';
  static const String brandAgenda = '/brand/agenda';
  static const String creatorAgenda = '/creator/agenda';
  static const String brandBookingReviewPattern = '/brand/bookings/:id/review';
  static String brandBookingReview(String id) => '/brand/bookings/$id/review';
  static const String creatorBookingReviewPattern =
      '/creator/bookings/:id/review';
  static String creatorBookingReview(String id) =>
      '/creator/bookings/$id/review';
  static const String creatorInvitations = '/creator/invitations';

  // Place de marché : missions, services au forfait, devis
  static const String brandCollections = '/brand/collections';
  static const String brandCreatorListPattern = '/brand/collections/lists/:id';
  static String brandCreatorList(String id) => '/brand/collections/lists/$id';
  static const String brandJobs = '/brand/jobs';
  static const String brandJobNew = '/brand/jobs/new';
  static const String brandJobPattern = '/brand/jobs/:id';
  static String brandJob(String id) => '/brand/jobs/$id';
  static const String brandJobEditPattern = '/brand/jobs/:id/edit';
  static String brandJobEdit(String id) => '/brand/jobs/$id/edit';
  static const String brandGigs = '/brand/gigs';
  static const String brandGigPattern = '/brand/gigs/:id';
  static String brandGig(String id) => '/brand/gigs/$id';
  static const String brandQuotes = '/brand/quotes';
  static const String brandQuoteNew = '/brand/quotes/new';
  static String brandQuoteNewFor(String creatorId) =>
      '/brand/quotes/new?creator=$creatorId';
  static const String brandQuotePattern = '/brand/quotes/:id';
  static String brandQuote(String id) => '/brand/quotes/$id';

  static const String creatorJobs = '/creator/jobs';
  static const String creatorJobPattern = '/creator/jobs/:id';
  static String creatorJob(String id) => '/creator/jobs/$id';
  static const String creatorApplications = '/creator/applications';
  static const String creatorGigs = '/creator/gigs';
  static const String creatorGigNew = '/creator/gigs/new';
  static const String creatorGigPattern = '/creator/gigs/:id';
  static String creatorGig(String id) => '/creator/gigs/$id';
  static const String creatorGigEditPattern = '/creator/gigs/:id/edit';
  static String creatorGigEdit(String id) => '/creator/gigs/$id/edit';
  static const String creatorAgency = '/creator/agency';
  static const String creatorAgencyInvite = '/creator/agency/invite';
  static const String creatorAgencyShares = '/creator/agency/shares';
  static const String creatorAgencyEdit = '/creator/agency/edit';
  static const String creatorAgencyPayouts = '/creator/agency/payouts';
  static const String creatorWallet = '/creator/me/wallet';
  static const String creatorWalletHistory = '/creator/me/wallet/history';
  static const String brandSubscription = '/brand/subscription';
  static const String brandPerformance = '/brand/performance';
  static const String brandRewards = '/brand/rewards';
  static const String brandRetainers = '/brand/retainers';
  static const String brandRetainerNew = '/brand/retainers/new';
  static String brandRetainerNewFor(String creatorId) =>
      '/brand/retainers/new?creator=$creatorId';
  static const String brandRetainerPattern = '/brand/retainers/:id';
  static String brandRetainer(String id) => '/brand/retainers/$id';
  static const String creatorRetainers = '/creator/retainers';
  static const String creatorRetainerPattern = '/creator/retainers/:id';
  static String creatorRetainer(String id) => '/creator/retainers/$id';
  static const String brandBookingTipPattern = '/brand/bookings/:id/tip';
  static String brandBookingTip(String id) => '/brand/bookings/$id/tip';
  static const String creatorQuotes = '/creator/quotes';
  static const String creatorQuotePattern = '/creator/quotes/:id';
  static String creatorQuote(String id) => '/creator/quotes/$id';

  // Commun : messagerie et notifications
  static const String chat = '/chat';
  static const String chatPattern = '/chat/:id';
  static String chatOf(String conversationId) => '/chat/$conversationId';
  static const String notifications = '/notifications';

  /// Profil public d'un créateur. `/creators/:id` (pluriel) et non
  /// `/creator/:id` : le préfixe `/creator` est réservé à l'espace créateur.
  static const String creatorPublicPattern = '/creators/:id';
  static const String brandPublicPattern = '/brands/:id';
  static String brandPublic(String id) => '/brands/$id';
  static String creatorPublic(String id) => '/creators/$id';

  // Contenu public (lisible sans compte) : accueil, textes légaux, aide,
  // ressources et pages par métier.
  static const String welcome = '/welcome';
  static const String legalPattern = '/legal/:slug';
  static String legal(String slug) => '/legal/$slug';
  static const String help = '/help';
  static const String resources = '/resources';
  static const String resourcePattern = '/resources/:slug';
  static String resource(String slug) => '/resources/$slug';
  static const String rolePagePattern = '/metiers/:slug';
  static String rolePage(String slug) => '/metiers/$slug';

  /// Pages de contenu public : accessibles à tous, connectés ou non.
  static bool isPublicContent(String path) {
    if (path == welcome || path == help || path == resources) return true;
    for (final prefix in const ['/legal/', '/resources/', '/metiers/']) {
      if (path.startsWith(prefix) && path.length > prefix.length) return true;
    }
    return false;
  }

  /// Routes accessibles sans session.
  static const Set<String> public = {
    login,
    register,
    verifyEmail,
    forgotPassword,
    resetPassword,
  };

  /// Accueil d'un rôle.
  static String homeFor(AppRole role) => switch (role) {
    AppRole.brand => brand,
    AppRole.creator => creator,
    AppRole.admin => admin,
  };
}
