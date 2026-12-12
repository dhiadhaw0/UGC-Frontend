//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/withdrawal_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'withdrawal_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WithdrawalView {
  /// Returns a new [WithdrawalView] instance.
  WithdrawalView({

     this.id,

     this.creatorId,

     this.creatorName,

     this.amount,

     this.currency,

     this.status,

     this.holderName,

     this.bankName,

     this.accountLast4,

     this.accountNumber,

     this.reference,

     this.adminNote,

     this.createdAt,

     this.decidedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'creatorName',
    required: false,
    includeIfNull: false,
  )


  final String? creatorName;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: WithdrawalStatus.unknownDefaultOpenApi,
  )


  final WithdrawalStatus? status;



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



  @JsonKey(
    
    name: r'accountNumber',
    required: false,
    includeIfNull: false,
  )


  final String? accountNumber;



  @JsonKey(
    
    name: r'reference',
    required: false,
    includeIfNull: false,
  )


  final String? reference;



  @JsonKey(
    
    name: r'adminNote',
    required: false,
    includeIfNull: false,
  )


  final String? adminNote;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'decidedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? decidedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WithdrawalView &&
      other.id == id &&
      other.creatorId == creatorId &&
      other.creatorName == creatorName &&
      other.amount == amount &&
      other.currency == currency &&
      other.status == status &&
      other.holderName == holderName &&
      other.bankName == bankName &&
      other.accountLast4 == accountLast4 &&
      other.accountNumber == accountNumber &&
      other.reference == reference &&
      other.adminNote == adminNote &&
      other.createdAt == createdAt &&
      other.decidedAt == decidedAt;

    @override
    int get hashCode =>
        id.hashCode +
        creatorId.hashCode +
        creatorName.hashCode +
        amount.hashCode +
        currency.hashCode +
        status.hashCode +
        holderName.hashCode +
        bankName.hashCode +
        accountLast4.hashCode +
        accountNumber.hashCode +
        reference.hashCode +
        adminNote.hashCode +
        createdAt.hashCode +
        decidedAt.hashCode;

  factory WithdrawalView.fromJson(Map<String, dynamic> json) => _$WithdrawalViewFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

