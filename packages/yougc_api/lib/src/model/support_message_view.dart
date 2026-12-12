//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'support_message_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportMessageView {
  /// Returns a new [SupportMessageView] instance.
  SupportMessageView({

     this.id,

     this.body,

     this.staff,

     this.mine,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'body',
    required: false,
    includeIfNull: false,
  )


  final String? body;



  @JsonKey(
    
    name: r'staff',
    required: false,
    includeIfNull: false,
  )


  final bool? staff;



  @JsonKey(
    
    name: r'mine',
    required: false,
    includeIfNull: false,
  )


  final bool? mine;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportMessageView &&
      other.id == id &&
      other.body == body &&
      other.staff == staff &&
      other.mine == mine &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        body.hashCode +
        staff.hashCode +
        mine.hashCode +
        createdAt.hashCode;

  factory SupportMessageView.fromJson(Map<String, dynamic> json) => _$SupportMessageViewFromJson(json);

  Map<String, dynamic> toJson() => _$SupportMessageViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

