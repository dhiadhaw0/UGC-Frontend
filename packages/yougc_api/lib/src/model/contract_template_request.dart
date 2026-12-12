//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'contract_template_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractTemplateRequest {
  /// Returns a new [ContractTemplateRequest] instance.
  ContractTemplateRequest({

    required  this.code,

    required  this.language,

    required  this.title,

    required  this.body,

     this.active,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'language',
    required: true,
    includeIfNull: false,
  )


  final String language;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractTemplateRequest &&
      other.code == code &&
      other.language == language &&
      other.title == title &&
      other.body == body &&
      other.active == active;

    @override
    int get hashCode =>
        code.hashCode +
        language.hashCode +
        title.hashCode +
        body.hashCode +
        active.hashCode;

  factory ContractTemplateRequest.fromJson(Map<String, dynamic> json) => _$ContractTemplateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ContractTemplateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

