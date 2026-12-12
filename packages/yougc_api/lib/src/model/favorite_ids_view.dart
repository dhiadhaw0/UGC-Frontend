//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'favorite_ids_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FavoriteIdsView {
  /// Returns a new [FavoriteIdsView] instance.
  FavoriteIdsView({

     this.creatorIds,
  });

  @JsonKey(
    
    name: r'creatorIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? creatorIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FavoriteIdsView &&
      other.creatorIds == creatorIds;

    @override
    int get hashCode =>
        creatorIds.hashCode;

  factory FavoriteIdsView.fromJson(Map<String, dynamic> json) => _$FavoriteIdsViewFromJson(json);

  Map<String, dynamic> toJson() => _$FavoriteIdsViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

