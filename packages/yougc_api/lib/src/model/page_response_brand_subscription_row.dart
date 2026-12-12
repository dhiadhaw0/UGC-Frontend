//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/brand_subscription_row.dart';
import 'package:json_annotation/json_annotation.dart';

part 'page_response_brand_subscription_row.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PageResponseBrandSubscriptionRow {
  /// Returns a new [PageResponseBrandSubscriptionRow] instance.
  PageResponseBrandSubscriptionRow({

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


  final List<BrandSubscriptionRow>? content;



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
    bool operator ==(Object other) => identical(this, other) || other is PageResponseBrandSubscriptionRow &&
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

  factory PageResponseBrandSubscriptionRow.fromJson(Map<String, dynamic> json) => _$PageResponseBrandSubscriptionRowFromJson(json);

  Map<String, dynamic> toJson() => _$PageResponseBrandSubscriptionRowToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

