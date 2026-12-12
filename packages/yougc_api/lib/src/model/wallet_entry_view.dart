//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/wallet_entry_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wallet_entry_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WalletEntryView {
  /// Returns a new [WalletEntryView] instance.
  WalletEntryView({

     this.id,

     this.kind,

     this.amount,

     this.currency,

     this.description,

     this.withdrawalId,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: WalletEntryKind.unknownDefaultOpenApi,
  )


  final WalletEntryKind? kind;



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
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'withdrawalId',
    required: false,
    includeIfNull: false,
  )


  final String? withdrawalId;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WalletEntryView &&
      other.id == id &&
      other.kind == kind &&
      other.amount == amount &&
      other.currency == currency &&
      other.description == description &&
      other.withdrawalId == withdrawalId &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        amount.hashCode +
        currency.hashCode +
        description.hashCode +
        withdrawalId.hashCode +
        createdAt.hashCode;

  factory WalletEntryView.fromJson(Map<String, dynamic> json) => _$WalletEntryViewFromJson(json);

  Map<String, dynamic> toJson() => _$WalletEntryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

