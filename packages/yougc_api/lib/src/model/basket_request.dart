//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/member_selection.dart';
import 'package:json_annotation/json_annotation.dart';

part 'basket_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BasketRequest {
  /// Returns a new [BasketRequest] instance.
  BasketRequest({

    required  this.members,
  });

  @JsonKey(
    
    name: r'members',
    required: true,
    includeIfNull: false,
  )


  final List<MemberSelection> members;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BasketRequest &&
      other.members == members;

    @override
    int get hashCode =>
        members.hashCode;

  factory BasketRequest.fromJson(Map<String, dynamic> json) => _$BasketRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BasketRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

