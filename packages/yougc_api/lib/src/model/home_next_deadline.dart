//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/calendar_item_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'home_next_deadline.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HomeNextDeadline {
  /// Returns a new [HomeNextDeadline] instance.
  HomeNextDeadline({

     this.kind,

     this.itemId,

     this.bookingId,

     this.bookingTitle,

     this.title,

     this.date,

     this.startsAt,
  });

  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CalendarItemKind.unknownDefaultOpenApi,
  )


  final CalendarItemKind? kind;



  @JsonKey(
    
    name: r'itemId',
    required: false,
    includeIfNull: false,
  )


  final String? itemId;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'bookingTitle',
    required: false,
    includeIfNull: false,
  )


  final String? bookingTitle;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'date',
    required: false,
    includeIfNull: false,
  )


  final DateTime? date;



  @JsonKey(
    
    name: r'startsAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startsAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HomeNextDeadline &&
      other.kind == kind &&
      other.itemId == itemId &&
      other.bookingId == bookingId &&
      other.bookingTitle == bookingTitle &&
      other.title == title &&
      other.date == date &&
      other.startsAt == startsAt;

    @override
    int get hashCode =>
        kind.hashCode +
        itemId.hashCode +
        bookingId.hashCode +
        bookingTitle.hashCode +
        title.hashCode +
        date.hashCode +
        startsAt.hashCode;

  factory HomeNextDeadline.fromJson(Map<String, dynamic> json) => _$HomeNextDeadlineFromJson(json);

  Map<String, dynamic> toJson() => _$HomeNextDeadlineToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

