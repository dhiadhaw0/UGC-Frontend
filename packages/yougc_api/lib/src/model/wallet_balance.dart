//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'wallet_balance.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WalletBalance {
  /// Returns a new [WalletBalance] instance.
  WalletBalance({

     this.currency,

     this.available,

     this.pending,
  });

  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'available',
    required: false,
    includeIfNull: false,
  )


  final num? available;



  @JsonKey(
    
    name: r'pending',
    required: false,
    includeIfNull: false,
  )


  final num? pending;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WalletBalance &&
      other.currency == currency &&
      other.available == available &&
      other.pending == pending;

    @override
    int get hashCode =>
        currency.hashCode +
        available.hashCode +
        pending.hashCode;

  factory WalletBalance.fromJson(Map<String, dynamic> json) => _$WalletBalanceFromJson(json);

  Map<String, dynamic> toJson() => _$WalletBalanceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

