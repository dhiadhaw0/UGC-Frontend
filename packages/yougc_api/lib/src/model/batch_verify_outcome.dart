//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/verification_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'batch_verify_outcome.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BatchVerifyOutcome {
  /// Returns a new [BatchVerifyOutcome] instance.
  BatchVerifyOutcome({

     this.creatorId,

     this.ok,

     this.code,

     this.status,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'ok',
    required: false,
    includeIfNull: false,
  )


  final bool? ok;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: VerificationStatus.unknownDefaultOpenApi,
  )


  final VerificationStatus? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BatchVerifyOutcome &&
      other.creatorId == creatorId &&
      other.ok == ok &&
      other.code == code &&
      other.status == status;

    @override
    int get hashCode =>
        creatorId.hashCode +
        ok.hashCode +
        code.hashCode +
        status.hashCode;

  factory BatchVerifyOutcome.fromJson(Map<String, dynamic> json) => _$BatchVerifyOutcomeFromJson(json);

  Map<String, dynamic> toJson() => _$BatchVerifyOutcomeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

