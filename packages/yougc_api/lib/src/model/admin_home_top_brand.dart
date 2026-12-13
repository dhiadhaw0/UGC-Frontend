//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/performance_money.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_top_brand.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeTopBrand {
  /// Returns a new [AdminHomeTopBrand] instance.
  AdminHomeTopBrand({

     this.brandId,

     this.name,

     this.payments,

     this.volume,
  });

  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'payments',
    required: false,
    includeIfNull: false,
  )


  final int? payments;



  @JsonKey(
    
    name: r'volume',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? volume;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeTopBrand &&
      other.brandId == brandId &&
      other.name == name &&
      other.payments == payments &&
      other.volume == volume;

    @override
    int get hashCode =>
        brandId.hashCode +
        name.hashCode +
        payments.hashCode +
        volume.hashCode;

  factory AdminHomeTopBrand.fromJson(Map<String, dynamic> json) => _$AdminHomeTopBrandFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeTopBrandToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

