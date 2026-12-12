//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/calendar_item_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'calendar_item_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CalendarItemView {
  /// Returns a new [CalendarItemView] instance.
  CalendarItemView({

     this.kind,

     this.id,

     this.bookingId,

     this.bookingTitle,

     this.title,

     this.date,

     this.startsAt,

     this.durationMinutes,

     this.allDay,

     this.status,
  });

  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CalendarItemKind.unknownDefaultOpenApi,
  )


  final CalendarItemKind? kind;



  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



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



  @JsonKey(
    
    name: r'durationMinutes',
    required: false,
    includeIfNull: false,
  )


  final int? durationMinutes;



  @JsonKey(
    
    name: r'allDay',
    required: false,
    includeIfNull: false,
  )


  final bool? allDay;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final String? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CalendarItemView &&
      other.kind == kind &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.bookingTitle == bookingTitle &&
      other.title == title &&
      other.date == date &&
      other.startsAt == startsAt &&
      other.durationMinutes == durationMinutes &&
      other.allDay == allDay &&
      other.status == status;

    @override
    int get hashCode =>
        kind.hashCode +
        id.hashCode +
        bookingId.hashCode +
        bookingTitle.hashCode +
        title.hashCode +
        date.hashCode +
        startsAt.hashCode +
        durationMinutes.hashCode +
        allDay.hashCode +
        status.hashCode;

  factory CalendarItemView.fromJson(Map<String, dynamic> json) => _$CalendarItemViewFromJson(json);

  Map<String, dynamic> toJson() => _$CalendarItemViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

