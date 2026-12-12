//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/contract_terms.dart';
import 'package:json_annotation/json_annotation.dart';

part 'contract_create_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractCreateRequest {
  /// Returns a new [ContractCreateRequest] instance.
  ContractCreateRequest({

    required  this.creatorId,

    required  this.templateId,

    required  this.terms,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: true,
    includeIfNull: false,
  )


  final String creatorId;



  @JsonKey(
    
    name: r'templateId',
    required: true,
    includeIfNull: false,
  )


  final String templateId;



  @JsonKey(
    
    name: r'terms',
    required: true,
    includeIfNull: false,
  )


  final ContractTerms terms;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractCreateRequest &&
      other.creatorId == creatorId &&
      other.templateId == templateId &&
      other.terms == terms;

    @override
    int get hashCode =>
        creatorId.hashCode +
        templateId.hashCode +
        terms.hashCode;

  factory ContractCreateRequest.fromJson(Map<String, dynamic> json) => _$ContractCreateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ContractCreateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

