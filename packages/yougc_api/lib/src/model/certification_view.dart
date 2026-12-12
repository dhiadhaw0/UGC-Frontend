//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'certification_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CertificationView {
  /// Returns a new [CertificationView] instance.
  CertificationView({

     this.id,

     this.name,

     this.issuer,

     this.year,

     this.credentialUrl,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'issuer',
    required: false,
    includeIfNull: false,
  )


  final String? issuer;



  @JsonKey(
    
    name: r'year',
    required: false,
    includeIfNull: false,
  )


  final int? year;



  @JsonKey(
    
    name: r'credentialUrl',
    required: false,
    includeIfNull: false,
  )


  final String? credentialUrl;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CertificationView &&
      other.id == id &&
      other.name == name &&
      other.issuer == issuer &&
      other.year == year &&
      other.credentialUrl == credentialUrl;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        issuer.hashCode +
        year.hashCode +
        credentialUrl.hashCode;

  factory CertificationView.fromJson(Map<String, dynamic> json) => _$CertificationViewFromJson(json);

  Map<String, dynamic> toJson() => _$CertificationViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

