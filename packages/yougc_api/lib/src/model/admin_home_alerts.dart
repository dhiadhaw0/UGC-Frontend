//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_alerts.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeAlerts {
  /// Returns a new [AdminHomeAlerts] instance.
  AdminHomeAlerts({

     this.withdrawalsPending,

     this.disputesOver48h,

     this.filesScanStuck,

     this.filesScanError,

     this.ledgerUnbalanced,
  });

  @JsonKey(
    
    name: r'withdrawalsPending',
    required: false,
    includeIfNull: false,
  )


  final int? withdrawalsPending;



  @JsonKey(
    
    name: r'disputesOver48h',
    required: false,
    includeIfNull: false,
  )


  final int? disputesOver48h;



  @JsonKey(
    
    name: r'filesScanStuck',
    required: false,
    includeIfNull: false,
  )


  final int? filesScanStuck;



  @JsonKey(
    
    name: r'filesScanError',
    required: false,
    includeIfNull: false,
  )


  final int? filesScanError;



  @JsonKey(
    
    name: r'ledgerUnbalanced',
    required: false,
    includeIfNull: false,
  )


  final int? ledgerUnbalanced;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeAlerts &&
      other.withdrawalsPending == withdrawalsPending &&
      other.disputesOver48h == disputesOver48h &&
      other.filesScanStuck == filesScanStuck &&
      other.filesScanError == filesScanError &&
      other.ledgerUnbalanced == ledgerUnbalanced;

    @override
    int get hashCode =>
        withdrawalsPending.hashCode +
        disputesOver48h.hashCode +
        filesScanStuck.hashCode +
        filesScanError.hashCode +
        ledgerUnbalanced.hashCode;

  factory AdminHomeAlerts.fromJson(Map<String, dynamic> json) => _$AdminHomeAlertsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeAlertsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

