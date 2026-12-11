//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/booking_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'status_history_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class StatusHistoryView {
  /// Returns a new [StatusHistoryView] instance.
  StatusHistoryView({

     this.fromStatus,

     this.toStatus,

     this.changedBy,

     this.reason,

     this.changedAt,
  });

  @JsonKey(
    
    name: r'fromStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BookingStatus.unknownDefaultOpenApi,
  )


  final BookingStatus? fromStatus;



  @JsonKey(
    
    name: r'toStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BookingStatus.unknownDefaultOpenApi,
  )


  final BookingStatus? toStatus;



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
    bool operator ==(Object other) => identical(this, other) || other is StatusHistoryView &&
      other.fromStatus == fromStatus &&
      other.toStatus == toStatus &&
      other.changedBy == changedBy &&
      other.reason == reason &&
      other.changedAt == changedAt;

    @override
    int get hashCode =>
        fromStatus.hashCode +
        toStatus.hashCode +
        changedBy.hashCode +
        reason.hashCode +
        changedAt.hashCode;

  factory StatusHistoryView.fromJson(Map<String, dynamic> json) => _$StatusHistoryViewFromJson(json);

  Map<String, dynamic> toJson() => _$StatusHistoryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

