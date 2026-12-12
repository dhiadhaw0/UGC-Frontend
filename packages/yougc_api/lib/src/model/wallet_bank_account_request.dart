//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'wallet_bank_account_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WalletBankAccountRequest {
  /// Returns a new [WalletBankAccountRequest] instance.
  WalletBankAccountRequest({

    required  this.holderName,

     this.bankName,

    required  this.accountNumber,
  });

  @JsonKey(
    
    name: r'holderName',
    required: true,
    includeIfNull: false,
  )


  final String holderName;



  @JsonKey(
    
    name: r'bankName',
    required: false,
    includeIfNull: false,
  )


  final String? bankName;



  @JsonKey(
    
    name: r'accountNumber',
    required: true,
    includeIfNull: false,
  )


  final String accountNumber;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WalletBankAccountRequest &&
      other.holderName == holderName &&
      other.bankName == bankName &&
      other.accountNumber == accountNumber;

    @override
    int get hashCode =>
        holderName.hashCode +
        bankName.hashCode +
        accountNumber.hashCode;

  factory WalletBankAccountRequest.fromJson(Map<String, dynamic> json) => _$WalletBankAccountRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WalletBankAccountRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

