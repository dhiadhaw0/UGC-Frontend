//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'erasure_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ErasureRequest {
  /// Returns a new [ErasureRequest] instance.
  ErasureRequest({

    required  this.password,
  });

  @JsonKey(
    
    name: r'password',
    required: true,
    includeIfNull: false,
  )


  final String password;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ErasureRequest &&
      other.password == password;

    @override
    int get hashCode =>
        password.hashCode;

  factory ErasureRequest.fromJson(Map<String, dynamic> json) => _$ErasureRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ErasureRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

