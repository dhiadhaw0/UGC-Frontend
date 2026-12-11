//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/dispute_decision.dart';
import 'package:json_annotation/json_annotation.dart';

part 'resolve_dispute_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ResolveDisputeRequest {
  /// Returns a new [ResolveDisputeRequest] instance.
  ResolveDisputeRequest({

    required  this.decision,

    required  this.resolution,

     this.brandSharePercent,
  });

  @JsonKey(
    
    name: r'decision',
    required: true,
    includeIfNull: false,
  unknownEnumValue: DisputeDecision.unknownDefaultOpenApi,
  )


  final DisputeDecision decision;



  @JsonKey(
    
    name: r'resolution',
    required: true,
    includeIfNull: false,
  )


  final String resolution;



          // minimum: 0.01
          // maximum: 99.99
  @JsonKey(
    
    name: r'brandSharePercent',
    required: false,
    includeIfNull: false,
  )


  final num? brandSharePercent;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ResolveDisputeRequest &&
      other.decision == decision &&
      other.resolution == resolution &&
      other.brandSharePercent == brandSharePercent;

    @override
    int get hashCode =>
        decision.hashCode +
        resolution.hashCode +
        brandSharePercent.hashCode;

  factory ResolveDisputeRequest.fromJson(Map<String, dynamic> json) => _$ResolveDisputeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ResolveDisputeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

