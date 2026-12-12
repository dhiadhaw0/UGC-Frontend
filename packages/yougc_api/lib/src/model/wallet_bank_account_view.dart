//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'wallet_bank_account_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WalletBankAccountView {
  /// Returns a new [WalletBankAccountView] instance.
  WalletBankAccountView({

     this.holderName,

     this.bankName,

     this.accountLast4,
  });

  @JsonKey(
    
    name: r'holderName',
    required: false,
    includeIfNull: false,
  )


  final String? holderName;



  @JsonKey(
    
    name: r'bankName',
    required: false,
    includeIfNull: false,
  )


  final String? bankName;



  @JsonKey(
    
    name: r'accountLast4',
    required: false,
    includeIfNull: false,
  )


  final String? accountLast4;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WalletBankAccountView &&
      other.holderName == holderName &&
      other.bankName == bankName &&
      other.accountLast4 == accountLast4;

    @override
    int get hashCode =>
        holderName.hashCode +
        bankName.hashCode +
        accountLast4.hashCode;

  factory WalletBankAccountView.fromJson(Map<String, dynamic> json) => _$WalletBankAccountViewFromJson(json);

  Map<String, dynamic> toJson() => _$WalletBankAccountViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

