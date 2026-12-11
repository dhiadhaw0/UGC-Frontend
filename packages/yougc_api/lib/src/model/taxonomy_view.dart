//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/tag_view.dart';
import 'package:yougc_api/src/model/named_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'taxonomy_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TaxonomyView {
  /// Returns a new [TaxonomyView] instance.
  TaxonomyView({

     this.categories,

     this.tags,
  });

  @JsonKey(
    
    name: r'categories',
    required: false,
    includeIfNull: false,
  )


  final List<NamedRef>? categories;



  @JsonKey(
    
    name: r'tags',
    required: false,
    includeIfNull: false,
  )


  final List<TagView>? tags;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TaxonomyView &&
      other.categories == categories &&
      other.tags == tags;

    @override
    int get hashCode =>
        categories.hashCode +
        tags.hashCode;

  factory TaxonomyView.fromJson(Map<String, dynamic> json) => _$TaxonomyViewFromJson(json);

  Map<String, dynamic> toJson() => _$TaxonomyViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

