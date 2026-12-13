//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:yougc_api/src/auth/api_key_auth.dart';
import 'package:yougc_api/src/auth/basic_auth.dart';
import 'package:yougc_api/src/auth/bearer_auth.dart';
import 'package:yougc_api/src/auth/oauth.dart';
import 'package:yougc_api/src/api/admin_api.dart';
import 'package:yougc_api/src/api/admin_home_api.dart';
import 'package:yougc_api/src/api/agencies_api.dart';
import 'package:yougc_api/src/api/analytics_api.dart';
import 'package:yougc_api/src/api/auth_api.dart';
import 'package:yougc_api/src/api/booking_api.dart';
import 'package:yougc_api/src/api/brand_collections_api.dart';
import 'package:yougc_api/src/api/brand_home_api.dart';
import 'package:yougc_api/src/api/brand_profile_api.dart';
import 'package:yougc_api/src/api/brand_public_page_api.dart';
import 'package:yougc_api/src/api/brief_api.dart';
import 'package:yougc_api/src/api/catalog_api.dart';
import 'package:yougc_api/src/api/chat_api.dart';
import 'package:yougc_api/src/api/content_api.dart';
import 'package:yougc_api/src/api/contract_templates_api.dart';
import 'package:yougc_api/src/api/creator_enrichment_api.dart';
import 'package:yougc_api/src/api/creator_home_api.dart';
import 'package:yougc_api/src/api/creator_profile_api.dart';
import 'package:yougc_api/src/api/delivery_api.dart';
import 'package:yougc_api/src/api/gigs_api.dart';
import 'package:yougc_api/src/api/gratuities_api.dart';
import 'package:yougc_api/src/api/health_api.dart';
import 'package:yougc_api/src/api/invoices_api.dart';
import 'package:yougc_api/src/api/jobs_api.dart';
import 'package:yougc_api/src/api/matching_api.dart';
import 'package:yougc_api/src/api/me_api.dart';
import 'package:yougc_api/src/api/moderation_api.dart';
import 'package:yougc_api/src/api/notification_api.dart';
import 'package:yougc_api/src/api/onboarding_api.dart';
import 'package:yougc_api/src/api/payment_api.dart';
import 'package:yougc_api/src/api/payout_account_api.dart';
import 'package:yougc_api/src/api/performance_api.dart';
import 'package:yougc_api/src/api/privacy_api.dart';
import 'package:yougc_api/src/api/project_board_api.dart';
import 'package:yougc_api/src/api/project_contracts_api.dart';
import 'package:yougc_api/src/api/project_files_api.dart';
import 'package:yougc_api/src/api/project_meetings_api.dart';
import 'package:yougc_api/src/api/public_reviews_api.dart';
import 'package:yougc_api/src/api/quotes_api.dart';
import 'package:yougc_api/src/api/retainers_api.dart';
import 'package:yougc_api/src/api/review_dispute_api.dart';
import 'package:yougc_api/src/api/rewards_api.dart';
import 'package:yougc_api/src/api/subscriptions_api.dart';
import 'package:yougc_api/src/api/support_api.dart';
import 'package:yougc_api/src/api/ugc_api.dart';
import 'package:yougc_api/src/api/wallet_api.dart';

class YougcApi {
  static const String basePath = r'http://localhost';

  final Dio dio;
  YougcApi({
    Dio? dio,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : 
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Get AdminApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AdminApi getAdminApi() {
    return AdminApi(dio);
  }

  /// Get AdminHomeApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AdminHomeApi getAdminHomeApi() {
    return AdminHomeApi(dio);
  }

  /// Get AgenciesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AgenciesApi getAgenciesApi() {
    return AgenciesApi(dio);
  }

  /// Get AnalyticsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AnalyticsApi getAnalyticsApi() {
    return AnalyticsApi(dio);
  }

  /// Get AuthApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuthApi getAuthApi() {
    return AuthApi(dio);
  }

  /// Get BookingApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BookingApi getBookingApi() {
    return BookingApi(dio);
  }

  /// Get BrandCollectionsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BrandCollectionsApi getBrandCollectionsApi() {
    return BrandCollectionsApi(dio);
  }

  /// Get BrandHomeApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BrandHomeApi getBrandHomeApi() {
    return BrandHomeApi(dio);
  }

  /// Get BrandProfileApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BrandProfileApi getBrandProfileApi() {
    return BrandProfileApi(dio);
  }

  /// Get BrandPublicPageApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BrandPublicPageApi getBrandPublicPageApi() {
    return BrandPublicPageApi(dio);
  }

  /// Get BriefApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BriefApi getBriefApi() {
    return BriefApi(dio);
  }

  /// Get CatalogApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CatalogApi getCatalogApi() {
    return CatalogApi(dio);
  }

  /// Get ChatApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ChatApi getChatApi() {
    return ChatApi(dio);
  }

  /// Get ContentApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ContentApi getContentApi() {
    return ContentApi(dio);
  }

  /// Get ContractTemplatesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ContractTemplatesApi getContractTemplatesApi() {
    return ContractTemplatesApi(dio);
  }

  /// Get CreatorEnrichmentApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CreatorEnrichmentApi getCreatorEnrichmentApi() {
    return CreatorEnrichmentApi(dio);
  }

  /// Get CreatorHomeApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CreatorHomeApi getCreatorHomeApi() {
    return CreatorHomeApi(dio);
  }

  /// Get CreatorProfileApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CreatorProfileApi getCreatorProfileApi() {
    return CreatorProfileApi(dio);
  }

  /// Get DeliveryApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  DeliveryApi getDeliveryApi() {
    return DeliveryApi(dio);
  }

  /// Get GigsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  GigsApi getGigsApi() {
    return GigsApi(dio);
  }

  /// Get GratuitiesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  GratuitiesApi getGratuitiesApi() {
    return GratuitiesApi(dio);
  }

  /// Get HealthApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  HealthApi getHealthApi() {
    return HealthApi(dio);
  }

  /// Get InvoicesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  InvoicesApi getInvoicesApi() {
    return InvoicesApi(dio);
  }

  /// Get JobsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  JobsApi getJobsApi() {
    return JobsApi(dio);
  }

  /// Get MatchingApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MatchingApi getMatchingApi() {
    return MatchingApi(dio);
  }

  /// Get MeApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MeApi getMeApi() {
    return MeApi(dio);
  }

  /// Get ModerationApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ModerationApi getModerationApi() {
    return ModerationApi(dio);
  }

  /// Get NotificationApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  NotificationApi getNotificationApi() {
    return NotificationApi(dio);
  }

  /// Get OnboardingApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  OnboardingApi getOnboardingApi() {
    return OnboardingApi(dio);
  }

  /// Get PaymentApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PaymentApi getPaymentApi() {
    return PaymentApi(dio);
  }

  /// Get PayoutAccountApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PayoutAccountApi getPayoutAccountApi() {
    return PayoutAccountApi(dio);
  }

  /// Get PerformanceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PerformanceApi getPerformanceApi() {
    return PerformanceApi(dio);
  }

  /// Get PrivacyApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PrivacyApi getPrivacyApi() {
    return PrivacyApi(dio);
  }

  /// Get ProjectBoardApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ProjectBoardApi getProjectBoardApi() {
    return ProjectBoardApi(dio);
  }

  /// Get ProjectContractsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ProjectContractsApi getProjectContractsApi() {
    return ProjectContractsApi(dio);
  }

  /// Get ProjectFilesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ProjectFilesApi getProjectFilesApi() {
    return ProjectFilesApi(dio);
  }

  /// Get ProjectMeetingsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ProjectMeetingsApi getProjectMeetingsApi() {
    return ProjectMeetingsApi(dio);
  }

  /// Get PublicReviewsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PublicReviewsApi getPublicReviewsApi() {
    return PublicReviewsApi(dio);
  }

  /// Get QuotesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  QuotesApi getQuotesApi() {
    return QuotesApi(dio);
  }

  /// Get RetainersApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  RetainersApi getRetainersApi() {
    return RetainersApi(dio);
  }

  /// Get ReviewDisputeApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ReviewDisputeApi getReviewDisputeApi() {
    return ReviewDisputeApi(dio);
  }

  /// Get RewardsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  RewardsApi getRewardsApi() {
    return RewardsApi(dio);
  }

  /// Get SubscriptionsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  SubscriptionsApi getSubscriptionsApi() {
    return SubscriptionsApi(dio);
  }

  /// Get SupportApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  SupportApi getSupportApi() {
    return SupportApi(dio);
  }

  /// Get UgcApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UgcApi getUgcApi() {
    return UgcApi(dio);
  }

  /// Get WalletApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WalletApi getWalletApi() {
    return WalletApi(dio);
  }
}
