//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_history_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignHistoryView {
  /// Returns a new [CampaignHistoryView] instance.
  CampaignHistoryView({

     this.from,

     this.to,

     this.changedBy,

     this.reason,

     this.changedAt,
  });

  @JsonKey(
    
    name: r'from',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignStatus.unknownDefaultOpenApi,
  )


  final CampaignStatus? from;



  @JsonKey(
    
    name: r'to',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignStatus.unknownDefaultOpenApi,
  )


  final CampaignStatus? to;



  @JsonKey(
    
    name: r'changedBy',
    required: false,
    includeIfNull: false,
  )


  final String? changedBy;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'changedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? changedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignHistoryView &&
      other.from == from &&
      other.to == to &&
      other.changedBy == changedBy &&
      other.reason == reason &&
      other.changedAt == changedAt;

    @override
    int get hashCode =>
        from.hashCode +
        to.hashCode +
        changedBy.hashCode +
        reason.hashCode +
        changedAt.hashCode;

  factory CampaignHistoryView.fromJson(Map<String, dynamic> json) => _$CampaignHistoryViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignHistoryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

