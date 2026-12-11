//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'offers_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OffersView {
  /// Returns a new [OffersView] instance.
  OffersView({

     this.queued,

     this.alreadyQueuedOrSent,
  });

  @JsonKey(
    
    name: r'queued',
    required: false,
    includeIfNull: false,
  )


  final int? queued;



  @JsonKey(
    
    name: r'alreadyQueuedOrSent',
    required: false,
    includeIfNull: false,
  )


  final int? alreadyQueuedOrSent;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OffersView &&
      other.queued == queued &&
      other.alreadyQueuedOrSent == alreadyQueuedOrSent;

    @override
    int get hashCode =>
        queued.hashCode +
        alreadyQueuedOrSent.hashCode;

  factory OffersView.fromJson(Map<String, dynamic> json) => _$OffersViewFromJson(json);

  Map<String, dynamic> toJson() => _$OffersViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

