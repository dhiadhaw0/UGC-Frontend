//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'contract_template_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractTemplateView {
  /// Returns a new [ContractTemplateView] instance.
  ContractTemplateView({

     this.id,

     this.code,

     this.language,

     this.title,

     this.body,

     this.active,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'language',
    required: false,
    includeIfNull: false,
  )


  final String? language;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'body',
    required: false,
    includeIfNull: false,
  )


  final String? body;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractTemplateView &&
      other.id == id &&
      other.code == code &&
      other.language == language &&
      other.title == title &&
      other.body == body &&
      other.active == active;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        language.hashCode +
        title.hashCode +
        body.hashCode +
        active.hashCode;

  factory ContractTemplateView.fromJson(Map<String, dynamic> json) => _$ContractTemplateViewFromJson(json);

  Map<String, dynamic> toJson() => _$ContractTemplateViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

