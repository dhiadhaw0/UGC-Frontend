//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'health_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HealthResponse {
  /// Returns a new [HealthResponse] instance.
  HealthResponse({

     this.status,

     this.service,

     this.time,
  });

  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final String? status;



  @JsonKey(
    
    name: r'service',
    required: false,
    includeIfNull: false,
  )


  final String? service;



  @JsonKey(
    
    name: r'time',
    required: false,
    includeIfNull: false,
  )


  final DateTime? time;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HealthResponse &&
      other.status == status &&
      other.service == service &&
      other.time == time;

    @override
    int get hashCode =>
        status.hashCode +
        service.hashCode +
        time.hashCode;

  factory HealthResponse.fromJson(Map<String, dynamic> json) => _$HealthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HealthResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

