//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/quote_status.dart';
import 'package:yougc_api/src/model/marketplace_creator_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'quote_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class QuoteView {
  /// Returns a new [QuoteView] instance.
  QuoteView({

     this.id,

     this.brandId,

     this.brandName,

     this.creator,

     this.title,

     this.description,

     this.budgetHint,

     this.status,

     this.price,

     this.currency,

     this.deliveryDays,

     this.offerMessage,

     this.offerExpiresAt,

     this.bookingId,

     this.conversationId,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'brandName',
    required: false,
    includeIfNull: false,
  )


  final String? brandName;



  @JsonKey(
    
    name: r'creator',
    required: false,
    includeIfNull: false,
  )


  final MarketplaceCreatorView? creator;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'budgetHint',
    required: false,
    includeIfNull: false,
  )


  final num? budgetHint;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: QuoteStatus.unknownDefaultOpenApi,
  )


  final QuoteStatus? status;



  @JsonKey(
    
    name: r'price',
    required: false,
    includeIfNull: false,
  )


  final num? price;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'deliveryDays',
    required: false,
    includeIfNull: false,
  )


  final int? deliveryDays;



  @JsonKey(
    
    name: r'offerMessage',
    required: false,
    includeIfNull: false,
  )


  final String? offerMessage;



  @JsonKey(
    
    name: r'offerExpiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? offerExpiresAt;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'conversationId',
    required: false,
    includeIfNull: false,
  )


  final String? conversationId;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is QuoteView &&
      other.id == id &&
      other.brandId == brandId &&
      other.brandName == brandName &&
      other.creator == creator &&
      other.title == title &&
      other.description == description &&
      other.budgetHint == budgetHint &&
      other.status == status &&
      other.price == price &&
      other.currency == currency &&
      other.deliveryDays == deliveryDays &&
      other.offerMessage == offerMessage &&
      other.offerExpiresAt == offerExpiresAt &&
      other.bookingId == bookingId &&
      other.conversationId == conversationId &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        brandId.hashCode +
        brandName.hashCode +
        creator.hashCode +
        title.hashCode +
        description.hashCode +
        budgetHint.hashCode +
        status.hashCode +
        price.hashCode +
        currency.hashCode +
        deliveryDays.hashCode +
        offerMessage.hashCode +
        offerExpiresAt.hashCode +
        bookingId.hashCode +
        conversationId.hashCode +
        createdAt.hashCode;

  factory QuoteView.fromJson(Map<String, dynamic> json) => _$QuoteViewFromJson(json);

  Map<String, dynamic> toJson() => _$QuoteViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

