//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/withdrawal_view.dart';
import 'package:yougc_api/src/model/wallet_bank_account_view.dart';
import 'package:yougc_api/src/model/payout_mode.dart';
import 'package:yougc_api/src/model/wallet_balance.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wallet_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WalletView {
  /// Returns a new [WalletView] instance.
  WalletView({

     this.payoutMode,

     this.stripeReady,

     this.minWithdrawal,

     this.balances,

     this.bankAccount,

     this.openWithdrawal,
  });

  @JsonKey(
    
    name: r'payoutMode',
    required: false,
    includeIfNull: false,
  unknownEnumValue: PayoutMode.unknownDefaultOpenApi,
  )


  final PayoutMode? payoutMode;



  @JsonKey(
    
    name: r'stripeReady',
    required: false,
    includeIfNull: false,
  )


  final bool? stripeReady;



  @JsonKey(
    
    name: r'minWithdrawal',
    required: false,
    includeIfNull: false,
  )


  final num? minWithdrawal;



  @JsonKey(
    
    name: r'balances',
    required: false,
    includeIfNull: false,
  )


  final List<WalletBalance>? balances;



  @JsonKey(
    
    name: r'bankAccount',
    required: false,
    includeIfNull: false,
  )


  final WalletBankAccountView? bankAccount;



  @JsonKey(
    
    name: r'openWithdrawal',
    required: false,
    includeIfNull: false,
  )


  final WithdrawalView? openWithdrawal;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WalletView &&
      other.payoutMode == payoutMode &&
      other.stripeReady == stripeReady &&
      other.minWithdrawal == minWithdrawal &&
      other.balances == balances &&
      other.bankAccount == bankAccount &&
      other.openWithdrawal == openWithdrawal;

    @override
    int get hashCode =>
        payoutMode.hashCode +
        stripeReady.hashCode +
        minWithdrawal.hashCode +
        balances.hashCode +
        bankAccount.hashCode +
        openWithdrawal.hashCode;

  factory WalletView.fromJson(Map<String, dynamic> json) => _$WalletViewFromJson(json);

  Map<String, dynamic> toJson() => _$WalletViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

