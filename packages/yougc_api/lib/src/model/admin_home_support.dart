//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_support.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeSupport {
  /// Returns a new [AdminHomeSupport] instance.
  AdminHomeSupport({

     this.ticketsAwaitingReply,

     this.mediationsOpen,

     this.averageFirstResponseHours,

     this.firstResponseSamples,
  });

  @JsonKey(
    
    name: r'ticketsAwaitingReply',
    required: false,
    includeIfNull: false,
  )


  final int? ticketsAwaitingReply;



  @JsonKey(
    
    name: r'mediationsOpen',
    required: false,
    includeIfNull: false,
  )


  final int? mediationsOpen;



  @JsonKey(
    
    name: r'averageFirstResponseHours',
    required: false,
    includeIfNull: false,
  )


  final double? averageFirstResponseHours;



  @JsonKey(
    
    name: r'firstResponseSamples',
    required: false,
    includeIfNull: false,
  )


  final int? firstResponseSamples;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeSupport &&
      other.ticketsAwaitingReply == ticketsAwaitingReply &&
      other.mediationsOpen == mediationsOpen &&
      other.averageFirstResponseHours == averageFirstResponseHours &&
      other.firstResponseSamples == firstResponseSamples;

    @override
    int get hashCode =>
        ticketsAwaitingReply.hashCode +
        mediationsOpen.hashCode +
        averageFirstResponseHours.hashCode +
        firstResponseSamples.hashCode;

  factory AdminHomeSupport.fromJson(Map<String, dynamic> json) => _$AdminHomeSupportFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeSupportToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

