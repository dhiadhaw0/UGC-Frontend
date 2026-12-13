//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'brand_todo_counts.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BrandTodoCounts {
  /// Returns a new [BrandTodoCounts] instance.
  BrandTodoCounts({

     this.deliveriesToReview,

     this.contentsToReview,

     this.applicationsToReview,

     this.quotesOffered,

     this.bookingsToPay,

     this.contractsToSign,

     this.meetingsNext24h,
  });

  @JsonKey(
    
    name: r'deliveriesToReview',
    required: false,
    includeIfNull: false,
  )


  final int? deliveriesToReview;



  @JsonKey(
    
    name: r'contentsToReview',
    required: false,
    includeIfNull: false,
  )


  final int? contentsToReview;



  @JsonKey(
    
    name: r'applicationsToReview',
    required: false,
    includeIfNull: false,
  )


  final int? applicationsToReview;



  @JsonKey(
    
    name: r'quotesOffered',
    required: false,
    includeIfNull: false,
  )


  final int? quotesOffered;



  @JsonKey(
    
    name: r'bookingsToPay',
    required: false,
    includeIfNull: false,
  )


  final int? bookingsToPay;



  @JsonKey(
    
    name: r'contractsToSign',
    required: false,
    includeIfNull: false,
  )


  final int? contractsToSign;



  @JsonKey(
    
    name: r'meetingsNext24h',
    required: false,
    includeIfNull: false,
  )


  final int? meetingsNext24h;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BrandTodoCounts &&
      other.deliveriesToReview == deliveriesToReview &&
      other.contentsToReview == contentsToReview &&
      other.applicationsToReview == applicationsToReview &&
      other.quotesOffered == quotesOffered &&
      other.bookingsToPay == bookingsToPay &&
      other.contractsToSign == contractsToSign &&
      other.meetingsNext24h == meetingsNext24h;

    @override
    int get hashCode =>
        deliveriesToReview.hashCode +
        contentsToReview.hashCode +
        applicationsToReview.hashCode +
        quotesOffered.hashCode +
        bookingsToPay.hashCode +
        contractsToSign.hashCode +
        meetingsNext24h.hashCode;

  factory BrandTodoCounts.fromJson(Map<String, dynamic> json) => _$BrandTodoCountsFromJson(json);

  Map<String, dynamic> toJson() => _$BrandTodoCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

