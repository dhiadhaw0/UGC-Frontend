//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/referral_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'referral_row.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReferralRow {
  /// Returns a new [ReferralRow] instance.
  ReferralRow({

     this.id,

     this.referrerCompany,

     this.referredCompany,

     this.status,

     this.createdAt,

     this.rewardedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'referrerCompany',
    required: false,
    includeIfNull: false,
  )


  final String? referrerCompany;



  @JsonKey(
    
    name: r'referredCompany',
    required: false,
    includeIfNull: false,
  )


  final String? referredCompany;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ReferralStatus.unknownDefaultOpenApi,
  )


  final ReferralStatus? status;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'rewardedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? rewardedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReferralRow &&
      other.id == id &&
      other.referrerCompany == referrerCompany &&
      other.referredCompany == referredCompany &&
      other.status == status &&
      other.createdAt == createdAt &&
      other.rewardedAt == rewardedAt;

    @override
    int get hashCode =>
        id.hashCode +
        referrerCompany.hashCode +
        referredCompany.hashCode +
        status.hashCode +
        createdAt.hashCode +
        rewardedAt.hashCode;

  factory ReferralRow.fromJson(Map<String, dynamic> json) => _$ReferralRowFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralRowToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

