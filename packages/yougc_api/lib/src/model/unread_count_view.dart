//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'unread_count_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UnreadCountView {
  /// Returns a new [UnreadCountView] instance.
  UnreadCountView({

     this.unread,
  });

  @JsonKey(
    
    name: r'unread',
    required: false,
    includeIfNull: false,
  )


  final int? unread;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UnreadCountView &&
      other.unread == unread;

    @override
    int get hashCode =>
        unread.hashCode;

  factory UnreadCountView.fromJson(Map<String, dynamic> json) => _$UnreadCountViewFromJson(json);

  Map<String, dynamic> toJson() => _$UnreadCountViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

