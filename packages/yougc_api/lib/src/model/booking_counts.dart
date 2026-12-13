//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'booking_counts.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BookingCounts {
  /// Returns a new [BookingCounts] instance.
  BookingCounts({

     this.total,

     this.active,

     this.completed,

     this.cancelled,

     this.disputed,
  });

  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final int? active;



  @JsonKey(
    
    name: r'completed',
    required: false,
    includeIfNull: false,
  )


  final int? completed;



  @JsonKey(
    
    name: r'cancelled',
    required: false,
    includeIfNull: false,
  )


  final int? cancelled;



  @JsonKey(
    
    name: r'disputed',
    required: false,
    includeIfNull: false,
  )


  final int? disputed;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BookingCounts &&
      other.total == total &&
      other.active == active &&
      other.completed == completed &&
      other.cancelled == cancelled &&
      other.disputed == disputed;

    @override
    int get hashCode =>
        total.hashCode +
        active.hashCode +
        completed.hashCode +
        cancelled.hashCode +
        disputed.hashCode;

  factory BookingCounts.fromJson(Map<String, dynamic> json) => _$BookingCountsFromJson(json);

  Map<String, dynamic> toJson() => _$BookingCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

