//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'gig_order_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GigOrderView {
  /// Returns a new [GigOrderView] instance.
  GigOrderView({

     this.id,

     this.gigId,

     this.packageId,

     this.bookingId,

     this.price,

     this.currency,

     this.deliveryDays,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'gigId',
    required: false,
    includeIfNull: false,
  )


  final String? gigId;



  @JsonKey(
    
    name: r'packageId',
    required: false,
    includeIfNull: false,
  )


  final String? packageId;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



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
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GigOrderView &&
      other.id == id &&
      other.gigId == gigId &&
      other.packageId == packageId &&
      other.bookingId == bookingId &&
      other.price == price &&
      other.currency == currency &&
      other.deliveryDays == deliveryDays &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        gigId.hashCode +
        packageId.hashCode +
        bookingId.hashCode +
        price.hashCode +
        currency.hashCode +
        deliveryDays.hashCode +
        createdAt.hashCode;

  factory GigOrderView.fromJson(Map<String, dynamic> json) => _$GigOrderViewFromJson(json);

  Map<String, dynamic> toJson() => _$GigOrderViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

