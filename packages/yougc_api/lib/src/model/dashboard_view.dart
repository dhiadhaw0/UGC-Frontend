//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dashboard_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DashboardView {
  /// Returns a new [DashboardView] instance.
  DashboardView({

     this.usersByType,

     this.creatorsPendingVerification,

     this.bookingsByStatus,

     this.paymentsByStatus,

     this.escrowedAmount,

     this.releasedAmount,

     this.platformRevenue,

     this.refundedAmount,

     this.openDisputes,
  });

  @JsonKey(
    
    name: r'usersByType',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? usersByType;



  @JsonKey(
    
    name: r'creatorsPendingVerification',
    required: false,
    includeIfNull: false,
  )


  final int? creatorsPendingVerification;



  @JsonKey(
    
    name: r'bookingsByStatus',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? bookingsByStatus;



  @JsonKey(
    
    name: r'paymentsByStatus',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? paymentsByStatus;



  @JsonKey(
    
    name: r'escrowedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? escrowedAmount;



  @JsonKey(
    
    name: r'releasedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? releasedAmount;



  @JsonKey(
    
    name: r'platformRevenue',
    required: false,
    includeIfNull: false,
  )


  final num? platformRevenue;



  @JsonKey(
    
    name: r'refundedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? refundedAmount;



  @JsonKey(
    
    name: r'openDisputes',
    required: false,
    includeIfNull: false,
  )


  final int? openDisputes;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DashboardView &&
      other.usersByType == usersByType &&
      other.creatorsPendingVerification == creatorsPendingVerification &&
      other.bookingsByStatus == bookingsByStatus &&
      other.paymentsByStatus == paymentsByStatus &&
      other.escrowedAmount == escrowedAmount &&
      other.releasedAmount == releasedAmount &&
      other.platformRevenue == platformRevenue &&
      other.refundedAmount == refundedAmount &&
      other.openDisputes == openDisputes;

    @override
    int get hashCode =>
        usersByType.hashCode +
        creatorsPendingVerification.hashCode +
        bookingsByStatus.hashCode +
        paymentsByStatus.hashCode +
        escrowedAmount.hashCode +
        releasedAmount.hashCode +
        platformRevenue.hashCode +
        refundedAmount.hashCode +
        openDisputes.hashCode;

  factory DashboardView.fromJson(Map<String, dynamic> json) => _$DashboardViewFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

