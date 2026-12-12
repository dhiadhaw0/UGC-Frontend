//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'certification_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CertificationRequest {
  /// Returns a new [CertificationRequest] instance.
  CertificationRequest({

    required  this.name,

     this.issuer,

     this.year,

     this.credentialUrl,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'issuer',
    required: false,
    includeIfNull: false,
  )


  final String? issuer;



          // minimum: 1970
          // maximum: 2100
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
    bool operator ==(Object other) => identical(this, other) || other is CertificationRequest &&
      other.name == name &&
      other.issuer == issuer &&
      other.year == year &&
      other.credentialUrl == credentialUrl;

    @override
    int get hashCode =>
        name.hashCode +
        issuer.hashCode +
        year.hashCode +
        credentialUrl.hashCode;

  factory CertificationRequest.fromJson(Map<String, dynamic> json) => _$CertificationRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CertificationRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

