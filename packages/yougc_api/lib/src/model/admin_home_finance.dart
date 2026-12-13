//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/performance_money.dart';
import 'package:yougc_api/src/model/admin_home_reconciliation.dart';
import 'package:yougc_api/src/model/admin_home_documents.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_finance.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeFinance {
  /// Returns a new [AdminHomeFinance] instance.
  AdminHomeFinance({

     this.escrow,

     this.withdrawalsToPay,

     this.withdrawalsToPayTotals,

     this.documentsThisMonth,

     this.refundsLast30Days,

     this.refundsLast30DaysTotals,

     this.reconciliation,
  });

  @JsonKey(
    
    name: r'escrow',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? escrow;



  @JsonKey(
    
    name: r'withdrawalsToPay',
    required: false,
    includeIfNull: false,
  )


  final int? withdrawalsToPay;



  @JsonKey(
    
    name: r'withdrawalsToPayTotals',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? withdrawalsToPayTotals;



  @JsonKey(
    
    name: r'documentsThisMonth',
    required: false,
    includeIfNull: false,
  )


  final AdminHomeDocuments? documentsThisMonth;



  @JsonKey(
    
    name: r'refundsLast30Days',
    required: false,
    includeIfNull: false,
  )


  final int? refundsLast30Days;



  @JsonKey(
    
    name: r'refundsLast30DaysTotals',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? refundsLast30DaysTotals;



  @JsonKey(
    
    name: r'reconciliation',
    required: false,
    includeIfNull: false,
  )


  final AdminHomeReconciliation? reconciliation;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeFinance &&
      other.escrow == escrow &&
      other.withdrawalsToPay == withdrawalsToPay &&
      other.withdrawalsToPayTotals == withdrawalsToPayTotals &&
      other.documentsThisMonth == documentsThisMonth &&
      other.refundsLast30Days == refundsLast30Days &&
      other.refundsLast30DaysTotals == refundsLast30DaysTotals &&
      other.reconciliation == reconciliation;

    @override
    int get hashCode =>
        escrow.hashCode +
        withdrawalsToPay.hashCode +
        withdrawalsToPayTotals.hashCode +
        documentsThisMonth.hashCode +
        refundsLast30Days.hashCode +
        refundsLast30DaysTotals.hashCode +
        reconciliation.hashCode;

  factory AdminHomeFinance.fromJson(Map<String, dynamic> json) => _$AdminHomeFinanceFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeFinanceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

