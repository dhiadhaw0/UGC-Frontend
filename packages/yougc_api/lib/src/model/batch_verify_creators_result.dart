//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/batch_verify_outcome.dart';
import 'package:json_annotation/json_annotation.dart';

part 'batch_verify_creators_result.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BatchVerifyCreatorsResult {
  /// Returns a new [BatchVerifyCreatorsResult] instance.
  BatchVerifyCreatorsResult({

     this.succeeded,

     this.failed,

     this.results,
  });

  @JsonKey(
    
    name: r'succeeded',
    required: false,
    includeIfNull: false,
  )


  final int? succeeded;



  @JsonKey(
    
    name: r'failed',
    required: false,
    includeIfNull: false,
  )


  final int? failed;



  @JsonKey(
    
    name: r'results',
    required: false,
    includeIfNull: false,
  )


  final List<BatchVerifyOutcome>? results;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BatchVerifyCreatorsResult &&
      other.succeeded == succeeded &&
      other.failed == failed &&
      other.results == results;

    @override
    int get hashCode =>
        succeeded.hashCode +
        failed.hashCode +
        results.hashCode;

  factory BatchVerifyCreatorsResult.fromJson(Map<String, dynamic> json) => _$BatchVerifyCreatorsResultFromJson(json);

  Map<String, dynamic> toJson() => _$BatchVerifyCreatorsResultToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

