import 'package:yougc_api/src/model/admin_brief_view.dart';
import 'package:yougc_api/src/model/admin_creator_view.dart';
import 'package:yougc_api/src/model/admin_payment_view.dart';
import 'package:yougc_api/src/model/admin_report_view.dart';
import 'package:yougc_api/src/model/agency_create_request.dart';
import 'package:yougc_api/src/model/agency_invitation_view.dart';
import 'package:yougc_api/src/model/agency_invite_request.dart';
import 'package:yougc_api/src/model/agency_member_view.dart';
import 'package:yougc_api/src/model/agency_payout_view.dart';
import 'package:yougc_api/src/model/agency_public_view.dart';
import 'package:yougc_api/src/model/agency_share_request.dart';
import 'package:yougc_api/src/model/agency_shares_request.dart';
import 'package:yougc_api/src/model/agency_update_request.dart';
import 'package:yougc_api/src/model/agency_view.dart';
import 'package:yougc_api/src/model/application_view.dart';
import 'package:yougc_api/src/model/apply_request.dart';
import 'package:yougc_api/src/model/audit_log_view.dart';
import 'package:yougc_api/src/model/availability_entry.dart';
import 'package:yougc_api/src/model/availability_update.dart';
import 'package:yougc_api/src/model/availability_view.dart';
import 'package:yougc_api/src/model/basket_request.dart';
import 'package:yougc_api/src/model/basket_view.dart';
import 'package:yougc_api/src/model/booking_member_view.dart';
import 'package:yougc_api/src/model/booking_summary_view.dart';
import 'package:yougc_api/src/model/booking_view.dart';
import 'package:yougc_api/src/model/brand_update.dart';
import 'package:yougc_api/src/model/brand_view.dart';
import 'package:yougc_api/src/model/brief_deliverable.dart';
import 'package:yougc_api/src/model/brief_request.dart';
import 'package:yougc_api/src/model/brief_update.dart';
import 'package:yougc_api/src/model/brief_view.dart';
import 'package:yougc_api/src/model/campaign_creator_view.dart';
import 'package:yougc_api/src/model/campaign_dashboard_view.dart';
import 'package:yougc_api/src/model/campaign_history_view.dart';
import 'package:yougc_api/src/model/campaign_insights_view.dart';
import 'package:yougc_api/src/model/campaign_payment_view.dart';
import 'package:yougc_api/src/model/campaign_proposal_view.dart';
import 'package:yougc_api/src/model/campaign_request.dart';
import 'package:yougc_api/src/model/campaign_size_view.dart';
import 'package:yougc_api/src/model/campaign_split_view.dart';
import 'package:yougc_api/src/model/campaign_summary_view.dart';
import 'package:yougc_api/src/model/campaign_view.dart';
import 'package:yougc_api/src/model/cancel_booking_request.dart';
import 'package:yougc_api/src/model/cancel_campaign_request.dart';
import 'package:yougc_api/src/model/confirm_shortlist_request.dart';
import 'package:yougc_api/src/model/connect_social_request.dart';
import 'package:yougc_api/src/model/conversation_view.dart';
import 'package:yougc_api/src/model/create_booking_request.dart';
import 'package:yougc_api/src/model/creator_insight_row.dart';
import 'package:yougc_api/src/model/creator_summary_view.dart';
import 'package:yougc_api/src/model/creator_update.dart';
import 'package:yougc_api/src/model/creator_view.dart';
import 'package:yougc_api/src/model/curated_team_request.dart';
import 'package:yougc_api/src/model/dashboard_view.dart';
import 'package:yougc_api/src/model/default_role_view.dart';
import 'package:yougc_api/src/model/delivery_file_request.dart';
import 'package:yougc_api/src/model/delivery_file_view.dart';
import 'package:yougc_api/src/model/delivery_view.dart';
import 'package:yougc_api/src/model/dispute_view.dart';
import 'package:yougc_api/src/model/earning_item.dart';
import 'package:yougc_api/src/model/earnings_total.dart';
import 'package:yougc_api/src/model/earnings_view.dart';
import 'package:yougc_api/src/model/email_request.dart';
import 'package:yougc_api/src/model/erasure_request.dart';
import 'package:yougc_api/src/model/file_view.dart';
import 'package:yougc_api/src/model/gig_order_view.dart';
import 'package:yougc_api/src/model/gig_request.dart';
import 'package:yougc_api/src/model/gig_view.dart';
import 'package:yougc_api/src/model/health_response.dart';
import 'package:yougc_api/src/model/insight_request.dart';
import 'package:yougc_api/src/model/insight_view.dart';
import 'package:yougc_api/src/model/job_request.dart';
import 'package:yougc_api/src/model/job_view.dart';
import 'package:yougc_api/src/model/login_request.dart';
import 'package:yougc_api/src/model/logout_request.dart';
import 'package:yougc_api/src/model/marketplace_creator_view.dart';
import 'package:yougc_api/src/model/member_selection.dart';
import 'package:yougc_api/src/model/message_view.dart';
import 'package:yougc_api/src/model/named_ref.dart';
import 'package:yougc_api/src/model/notification_view.dart';
import 'package:yougc_api/src/model/offer_view.dart';
import 'package:yougc_api/src/model/offers_request.dart';
import 'package:yougc_api/src/model/offers_view.dart';
import 'package:yougc_api/src/model/onboarding_link_view.dart';
import 'package:yougc_api/src/model/open_dispute_request.dart';
import 'package:yougc_api/src/model/order_gig_request.dart';
import 'package:yougc_api/src/model/package_request.dart';
import 'package:yougc_api/src/model/package_view.dart';
import 'package:yougc_api/src/model/page_response_admin_brief_view.dart';
import 'package:yougc_api/src/model/page_response_admin_creator_view.dart';
import 'package:yougc_api/src/model/page_response_admin_payment_view.dart';
import 'package:yougc_api/src/model/page_response_admin_report_view.dart';
import 'package:yougc_api/src/model/page_response_agency_payout_view.dart';
import 'package:yougc_api/src/model/page_response_application_view.dart';
import 'package:yougc_api/src/model/page_response_audit_log_view.dart';
import 'package:yougc_api/src/model/page_response_booking_summary_view.dart';
import 'package:yougc_api/src/model/page_response_brief_view.dart';
import 'package:yougc_api/src/model/page_response_campaign_creator_view.dart';
import 'package:yougc_api/src/model/page_response_campaign_summary_view.dart';
import 'package:yougc_api/src/model/page_response_creator_summary_view.dart';
import 'package:yougc_api/src/model/page_response_dispute_view.dart';
import 'package:yougc_api/src/model/page_response_earning_item.dart';
import 'package:yougc_api/src/model/page_response_file_view.dart';
import 'package:yougc_api/src/model/page_response_gig_view.dart';
import 'package:yougc_api/src/model/page_response_job_view.dart';
import 'package:yougc_api/src/model/page_response_message_view.dart';
import 'package:yougc_api/src/model/page_response_notification_view.dart';
import 'package:yougc_api/src/model/page_response_offer_view.dart';
import 'package:yougc_api/src/model/page_response_quote_view.dart';
import 'package:yougc_api/src/model/pay_intent_view.dart';
import 'package:yougc_api/src/model/payment_view.dart';
import 'package:yougc_api/src/model/payout_account_view.dart';
import 'package:yougc_api/src/model/plan_request.dart';
import 'package:yougc_api/src/model/plan_view.dart';
import 'package:yougc_api/src/model/portfolio_item_create.dart';
import 'package:yougc_api/src/model/portfolio_item_view.dart';
import 'package:yougc_api/src/model/preference_item.dart';
import 'package:yougc_api/src/model/preferences_update.dart';
import 'package:yougc_api/src/model/preferences_view.dart';
import 'package:yougc_api/src/model/presign_request.dart';
import 'package:yougc_api/src/model/presigned_upload.dart';
import 'package:yougc_api/src/model/production_type_view.dart';
import 'package:yougc_api/src/model/quote_offer_request.dart';
import 'package:yougc_api/src/model/quote_request.dart';
import 'package:yougc_api/src/model/quote_view.dart';
import 'package:yougc_api/src/model/rate_range_update.dart';
import 'package:yougc_api/src/model/rate_range_view.dart';
import 'package:yougc_api/src/model/rate_ranges_update.dart';
import 'package:yougc_api/src/model/refresh_request.dart';
import 'package:yougc_api/src/model/refund_request.dart';
import 'package:yougc_api/src/model/refund_view.dart';
import 'package:yougc_api/src/model/register_device_request.dart';
import 'package:yougc_api/src/model/register_request.dart';
import 'package:yougc_api/src/model/register_response.dart';
import 'package:yougc_api/src/model/remove_creator_request.dart';
import 'package:yougc_api/src/model/report_request.dart';
import 'package:yougc_api/src/model/report_view.dart';
import 'package:yougc_api/src/model/reset_password_request.dart';
import 'package:yougc_api/src/model/resolve_dispute_request.dart';
import 'package:yougc_api/src/model/resolve_report_request.dart';
import 'package:yougc_api/src/model/review_request.dart';
import 'package:yougc_api/src/model/review_view.dart';
import 'package:yougc_api/src/model/revision_request.dart';
import 'package:yougc_api/src/model/send_message_request.dart';
import 'package:yougc_api/src/model/setting_update.dart';
import 'package:yougc_api/src/model/setting_view.dart';
import 'package:yougc_api/src/model/shipping_update.dart';
import 'package:yougc_api/src/model/shipping_view.dart';
import 'package:yougc_api/src/model/shortlist_entry.dart';
import 'package:yougc_api/src/model/shortlist_view.dart';
import 'package:yougc_api/src/model/size_role_view.dart';
import 'package:yougc_api/src/model/social_connection_view.dart';
import 'package:yougc_api/src/model/split_view.dart';
import 'package:yougc_api/src/model/status_history_view.dart';
import 'package:yougc_api/src/model/submit_delivery_request.dart';
import 'package:yougc_api/src/model/tag_view.dart';
import 'package:yougc_api/src/model/taxonomy_view.dart';
import 'package:yougc_api/src/model/team_member_view.dart';
import 'package:yougc_api/src/model/team_view.dart';
import 'package:yougc_api/src/model/token_response.dart';
import 'package:yougc_api/src/model/ugc_brief_view.dart';
import 'package:yougc_api/src/model/ugc_deliverable_request.dart';
import 'package:yougc_api/src/model/ugc_deliverable_view.dart';
import 'package:yougc_api/src/model/ugc_profile_update.dart';
import 'package:yougc_api/src/model/ugc_profile_view.dart';
import 'package:yougc_api/src/model/unread_count_view.dart';
import 'package:yougc_api/src/model/update_me_request.dart';
import 'package:yougc_api/src/model/user_view.dart';
import 'package:yougc_api/src/model/verify_creator_request.dart';
import 'package:yougc_api/src/model/verify_email_request.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

  ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType, {bool growable= true}) {
      switch (targetType) {
        case 'String':
          return '$value' as ReturnType;
        case 'int':
          return (value is int ? value : int.parse('$value')) as ReturnType;
        case 'bool':
          if (value is bool) {
            return value as ReturnType;
          }
          final valueString = '$value'.toLowerCase();
          return (valueString == 'true' || valueString == '1') as ReturnType;
        case 'double':
          return (value is double ? value : double.parse('$value')) as ReturnType;
        case 'AccountStatus':
          
          
        case 'AdminBriefView':
          return AdminBriefView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminCreatorView':
          return AdminCreatorView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminPaymentView':
          return AdminPaymentView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminReportView':
          return AdminReportView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyCreateRequest':
          return AgencyCreateRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyInvitationView':
          return AgencyInvitationView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyInviteRequest':
          return AgencyInviteRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyMemberStatus':
          
          
        case 'AgencyMemberView':
          return AgencyMemberView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyPayoutView':
          return AgencyPayoutView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyPublicView':
          return AgencyPublicView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyShareRequest':
          return AgencyShareRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencySharesRequest':
          return AgencySharesRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyUpdateRequest':
          return AgencyUpdateRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AgencyView':
          return AgencyView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ApplicationStatus':
          
          
        case 'ApplicationView':
          return ApplicationView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ApplyRequest':
          return ApplyRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AuditLogView':
          return AuditLogView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AvailabilityEntry':
          return AvailabilityEntry.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AvailabilityKind':
          
          
        case 'AvailabilityUpdate':
          return AvailabilityUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AvailabilityView':
          return AvailabilityView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BasketRequest':
          return BasketRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BasketView':
          return BasketView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BookingMemberView':
          return BookingMemberView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BookingMode':
          
          
        case 'BookingSource':
          
          
        case 'BookingStatus':
          
          
        case 'BookingSummaryView':
          return BookingSummaryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BookingView':
          return BookingView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BrandUpdate':
          return BrandUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BrandView':
          return BrandView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BriefDeliverable':
          return BriefDeliverable.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BriefRequest':
          return BriefRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BriefStatus':
          
          
        case 'BriefUpdate':
          return BriefUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BriefView':
          return BriefView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BudgetTier':
          
          
        case 'CampaignCreatorView':
          return CampaignCreatorView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignDashboardView':
          return CampaignDashboardView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignHistoryView':
          return CampaignHistoryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignInsightsView':
          return CampaignInsightsView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignObjective':
          
          
        case 'CampaignPaymentView':
          return CampaignPaymentView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignProposalView':
          return CampaignProposalView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignRequest':
          return CampaignRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignSize':
          
          
        case 'CampaignSizeView':
          return CampaignSizeView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignSplitView':
          return CampaignSplitView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignStatus':
          
          
        case 'CampaignSummaryView':
          return CampaignSummaryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CampaignView':
          return CampaignView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CancelBookingRequest':
          return CancelBookingRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CancelCampaignRequest':
          return CancelCampaignRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ConfirmShortlistRequest':
          return ConfirmShortlistRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ConnectSocialRequest':
          return ConnectSocialRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ConnectionStatus':
          
          
        case 'ConversationView':
          return ConversationView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreateBookingRequest':
          return CreateBookingRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreativeRole':
          
          
        case 'CreatorCampaignStatus':
          
          
        case 'CreatorInsightRow':
          return CreatorInsightRow.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreatorSummaryView':
          return CreatorSummaryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreatorTier':
          
          
        case 'CreatorUpdate':
          return CreatorUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreatorView':
          return CreatorView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CuratedTeamRequest':
          return CuratedTeamRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DashboardView':
          return DashboardView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DefaultRoleView':
          return DefaultRoleView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DeliverableStatus':
          
          
        case 'DeliverableType':
          
          
        case 'DeliveryFileRequest':
          return DeliveryFileRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DeliveryFileView':
          return DeliveryFileView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DeliveryStatus':
          
          
        case 'DeliveryView':
          return DeliveryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DevicePlatform':
          
          
        case 'DisputeDecision':
          
          
        case 'DisputeStatus':
          
          
        case 'DisputeView':
          return DisputeView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'EarningItem':
          return EarningItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'EarningSource':
          
          
        case 'EarningsTotal':
          return EarningsTotal.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'EarningsView':
          return EarningsView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'EmailRequest':
          return EmailRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ErasureRequest':
          return ErasureRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'FilePurpose':
          
          
        case 'FileScanStatus':
          
          
        case 'FileView':
          return FileView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'GigOrderView':
          return GigOrderView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'GigPackageTier':
          
          
        case 'GigRequest':
          return GigRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'GigStatus':
          
          
        case 'GigView':
          return GigView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'HealthResponse':
          return HealthResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'InsightRequest':
          return InsightRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'InsightSource':
          
          
        case 'InsightView':
          return InsightView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JobRequest':
          return JobRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JobStatus':
          
          
        case 'JobView':
          return JobView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LoginRequest':
          return LoginRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LogoutRequest':
          return LogoutRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MarketplaceCreatorView':
          return MarketplaceCreatorView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MediaType':
          
          
        case 'MemberInviteStatus':
          
          
        case 'MemberSelection':
          return MemberSelection.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MessageType':
          
          
        case 'MessageView':
          return MessageView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ModerationAction':
          
          
        case 'NamedRef':
          return NamedRef.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'NotificationChannel':
          
          
        case 'NotificationView':
          return NotificationView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'OfferView':
          return OfferView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'OffersRequest':
          return OffersRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'OffersView':
          return OffersView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'OnboardingLinkView':
          return OnboardingLinkView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'OpenDisputeRequest':
          return OpenDisputeRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'OrderGigRequest':
          return OrderGigRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PackageRequest':
          return PackageRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PackageView':
          return PackageView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseAdminBriefView':
          return PageResponseAdminBriefView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseAdminCreatorView':
          return PageResponseAdminCreatorView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseAdminPaymentView':
          return PageResponseAdminPaymentView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseAdminReportView':
          return PageResponseAdminReportView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseAgencyPayoutView':
          return PageResponseAgencyPayoutView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseApplicationView':
          return PageResponseApplicationView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseAuditLogView':
          return PageResponseAuditLogView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseBookingSummaryView':
          return PageResponseBookingSummaryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseBriefView':
          return PageResponseBriefView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseCampaignCreatorView':
          return PageResponseCampaignCreatorView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseCampaignSummaryView':
          return PageResponseCampaignSummaryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseCreatorSummaryView':
          return PageResponseCreatorSummaryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseDisputeView':
          return PageResponseDisputeView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseEarningItem':
          return PageResponseEarningItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseFileView':
          return PageResponseFileView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseGigView':
          return PageResponseGigView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseJobView':
          return PageResponseJobView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseMessageView':
          return PageResponseMessageView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseNotificationView':
          return PageResponseNotificationView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseOfferView':
          return PageResponseOfferView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PageResponseQuoteView':
          return PageResponseQuoteView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PayIntentView':
          return PayIntentView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PaymentStatus':
          
          
        case 'PaymentView':
          return PaymentView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PayoutAccountView':
          return PayoutAccountView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PayoutOnboardingStatus':
          
          
        case 'PlanRequest':
          return PlanRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PlanView':
          return PlanView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PortfolioItemCreate':
          return PortfolioItemCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PortfolioItemView':
          return PortfolioItemView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PreferenceItem':
          return PreferenceItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PreferencesUpdate':
          return PreferencesUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PreferencesView':
          return PreferencesView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PresignRequest':
          return PresignRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PresignedUpload':
          return PresignedUpload.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ProductionCategory':
          
          
        case 'ProductionComplexity':
          
          
        case 'ProductionTypeView':
          return ProductionTypeView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ProposalSource':
          
          
        case 'ProposalStatus':
          
          
        case 'QuoteOfferRequest':
          return QuoteOfferRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'QuoteRequest':
          return QuoteRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'QuoteStatus':
          
          
        case 'QuoteView':
          return QuoteView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RateRangeUpdate':
          return RateRangeUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RateRangeView':
          return RateRangeView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RateRangesUpdate':
          return RateRangesUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RefreshRequest':
          return RefreshRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RefundRequest':
          return RefundRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RefundStatus':
          
          
        case 'RefundView':
          return RefundView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RegisterDeviceRequest':
          return RegisterDeviceRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RegisterRequest':
          return RegisterRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RegisterResponse':
          return RegisterResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RemoveCreatorRequest':
          return RemoveCreatorRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ReportReason':
          
          
        case 'ReportRequest':
          return ReportRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ReportStatus':
          
          
        case 'ReportTargetType':
          
          
        case 'ReportView':
          return ReportView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ResetPasswordRequest':
          return ResetPasswordRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ResolveDisputeRequest':
          return ResolveDisputeRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ResolveReportRequest':
          return ResolveReportRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ReviewRequest':
          return ReviewRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ReviewView':
          return ReviewView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RevisionRequest':
          return RevisionRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SendMessageRequest':
          return SendMessageRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SettingUpdate':
          return SettingUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SettingView':
          return SettingView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ShippingStatus':
          
          
        case 'ShippingUpdate':
          return ShippingUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ShippingView':
          return ShippingView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ShortlistEntry':
          return ShortlistEntry.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ShortlistView':
          return ShortlistView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SizeRoleView':
          return SizeRoleView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SocialConnectionView':
          return SocialConnectionView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SocialPlatform':
          
          
        case 'SplitStatus':
          
          
        case 'SplitView':
          return SplitView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'StatusHistoryView':
          return StatusHistoryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SubmitDeliveryRequest':
          return SubmitDeliveryRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TagType':
          
          
        case 'TagView':
          return TagView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TaxonomyView':
          return TaxonomyView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TeamMemberView':
          return TeamMemberView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TeamView':
          return TeamView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TokenResponse':
          return TokenResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UgcBriefSource':
          
          
        case 'UgcBriefView':
          return UgcBriefView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UgcDeliverableRequest':
          return UgcDeliverableRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UgcDeliverableView':
          return UgcDeliverableView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UgcProfileUpdate':
          return UgcProfileUpdate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UgcProfileView':
          return UgcProfileView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UnreadCountView':
          return UnreadCountView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UpdateMeRequest':
          return UpdateMeRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UserType':
          
          
        case 'UserView':
          return UserView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'VerificationStatus':
          
          
        case 'VerifyCreatorRequest':
          return VerifyCreatorRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'VerifyEmailRequest':
          return VerifyEmailRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        default:
          RegExpMatch? match;

          if (value is List && (match = _regList.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toList(growable: growable) as ReturnType;
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toSet() as ReturnType;
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
            targetType = match![1]!.trim(); // ignore: parameter_assignments
            return Map<String, BaseType>.fromIterables(
              value.keys as Iterable<String>,
              value.values.map((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable)),
            ) as ReturnType;
          }
          break;
    }
    throw Exception('Cannot deserialize');
  }