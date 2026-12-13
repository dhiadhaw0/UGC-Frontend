//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/admin_home_growth.dart';
import 'package:yougc_api/src/model/admin_role.dart';
import 'package:yougc_api/src/model/admin_home_finance.dart';
import 'package:yougc_api/src/model/admin_home_moderation.dart';
import 'package:yougc_api/src/model/admin_home_alerts.dart';
import 'package:yougc_api/src/model/admin_home_support.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeView {
  /// Returns a new [AdminHomeView] instance.
  AdminHomeView({

     this.role,

     this.alerts,

     this.finance,

     this.moderation,

     this.support,

     this.growth,
  });

  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AdminRole.unknownDefaultOpenApi,
  )


  final AdminRole? role;



  @JsonKey(
    
    name: r'alerts',
    required: false,
    includeIfNull: false,
  )


  final AdminHomeAlerts? alerts;



  @JsonKey(
    
    name: r'finance',
    required: false,
    includeIfNull: false,
  )


  final AdminHomeFinance? finance;



  @JsonKey(
    
    name: r'moderation',
    required: false,
    includeIfNull: false,
  )


  final AdminHomeModeration? moderation;



  @JsonKey(
    
    name: r'support',
    required: false,
    includeIfNull: false,
  )


  final AdminHomeSupport? support;



  @JsonKey(
    
    name: r'growth',
    required: false,
    includeIfNull: false,
  )


  final AdminHomeGrowth? growth;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeView &&
      other.role == role &&
      other.alerts == alerts &&
      other.finance == finance &&
      other.moderation == moderation &&
      other.support == support &&
      other.growth == growth;

    @override
    int get hashCode =>
        role.hashCode +
        alerts.hashCode +
        finance.hashCode +
        moderation.hashCode +
        support.hashCode +
        growth.hashCode;

  factory AdminHomeView.fromJson(Map<String, dynamic> json) => _$AdminHomeViewFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

