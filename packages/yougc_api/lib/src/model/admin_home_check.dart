//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/performance_money.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_check.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeCheck {
  /// Returns a new [AdminHomeCheck] instance.
  AdminHomeCheck({

     this.code,

     this.ok,

     this.count,

     this.differences,
  });

  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'ok',
    required: false,
    includeIfNull: false,
  )


  final bool? ok;



  @JsonKey(
    
    name: r'count',
    required: false,
    includeIfNull: false,
  )


  final int? count;



  @JsonKey(
    
    name: r'differences',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? differences;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeCheck &&
      other.code == code &&
      other.ok == ok &&
      other.count == count &&
      other.differences == differences;

    @override
    int get hashCode =>
        code.hashCode +
        ok.hashCode +
        count.hashCode +
        differences.hashCode;

  factory AdminHomeCheck.fromJson(Map<String, dynamic> json) => _$AdminHomeCheckFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeCheckToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

