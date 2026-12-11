//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/earning_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'page_response_earning_item.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PageResponseEarningItem {
  /// Returns a new [PageResponseEarningItem] instance.
  PageResponseEarningItem({

     this.content,

     this.page,

     this.size,

     this.totalElements,

     this.totalPages,
  });

  @JsonKey(
    
    name: r'content',
    required: false,
    includeIfNull: false,
  )


  final List<EarningItem>? content;



  @JsonKey(
    
    name: r'page',
    required: false,
    includeIfNull: false,
  )


  final int? page;



  @JsonKey(
    
    name: r'size',
    required: false,
    includeIfNull: false,
  )


  final int? size;



  @JsonKey(
    
    name: r'totalElements',
    required: false,
    includeIfNull: false,
  )


  final int? totalElements;



  @JsonKey(
    
    name: r'totalPages',
    required: false,
    includeIfNull: false,
  )


  final int? totalPages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PageResponseEarningItem &&
      other.content == content &&
      other.page == page &&
      other.size == size &&
      other.totalElements == totalElements &&
      other.totalPages == totalPages;

    @override
    int get hashCode =>
        content.hashCode +
        page.hashCode +
        size.hashCode +
        totalElements.hashCode +
        totalPages.hashCode;

  factory PageResponseEarningItem.fromJson(Map<String, dynamic> json) => _$PageResponseEarningItemFromJson(json);

  Map<String, dynamic> toJson() => _$PageResponseEarningItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

