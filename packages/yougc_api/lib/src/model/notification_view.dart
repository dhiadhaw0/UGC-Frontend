//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'notification_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class NotificationView {
  /// Returns a new [NotificationView] instance.
  NotificationView({

     this.id,

     this.type,

     this.title,

     this.body,

     this.data,

     this.readAt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  )


  final String? type;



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
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? data;



  @JsonKey(
    
    name: r'readAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? readAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is NotificationView &&
      other.id == id &&
      other.type == type &&
      other.title == title &&
      other.body == body &&
      other.data == data &&
      other.readAt == readAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        type.hashCode +
        title.hashCode +
        body.hashCode +
        data.hashCode +
        readAt.hashCode +
        createdAt.hashCode;

  factory NotificationView.fromJson(Map<String, dynamic> json) => _$NotificationViewFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

