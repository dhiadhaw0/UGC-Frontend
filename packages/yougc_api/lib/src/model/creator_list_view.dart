//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'creator_list_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorListView {
  /// Returns a new [CreatorListView] instance.
  CreatorListView({

     this.id,

     this.name,

     this.memberCount,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'memberCount',
    required: false,
    includeIfNull: false,
  )


  final int? memberCount;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorListView &&
      other.id == id &&
      other.name == name &&
      other.memberCount == memberCount &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        memberCount.hashCode +
        createdAt.hashCode;

  factory CreatorListView.fromJson(Map<String, dynamic> json) => _$CreatorListViewFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorListViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

