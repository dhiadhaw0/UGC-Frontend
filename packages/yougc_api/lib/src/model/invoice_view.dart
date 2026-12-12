//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/invoice_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'invoice_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class InvoiceView {
  /// Returns a new [InvoiceView] instance.
  InvoiceView({

     this.id,

     this.number,

     this.kind,

     this.issuedAt,

     this.currency,

     this.gross,

     this.commissionTtc,

     this.commissionHt,

     this.vatPercent,

     this.vatAmount,

     this.netPaid,

     this.withholdingPercent,

     this.withholdingAmount,

     this.description,

     this.issuerName,

     this.issuerTaxId,

     this.recipientName,

     this.recipientTaxId,

     this.recipientAddress,

     this.bookingId,

     this.ugcCampaignId,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'number',
    required: false,
    includeIfNull: false,
  )


  final String? number;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: InvoiceKind.unknownDefaultOpenApi,
  )


  final InvoiceKind? kind;



  @JsonKey(
    
    name: r'issuedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? issuedAt;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'gross',
    required: false,
    includeIfNull: false,
  )


  final num? gross;



  @JsonKey(
    
    name: r'commissionTtc',
    required: false,
    includeIfNull: false,
  )


  final num? commissionTtc;



  @JsonKey(
    
    name: r'commissionHt',
    required: false,
    includeIfNull: false,
  )


  final num? commissionHt;



  @JsonKey(
    
    name: r'vatPercent',
    required: false,
    includeIfNull: false,
  )


  final num? vatPercent;



  @JsonKey(
    
    name: r'vatAmount',
    required: false,
    includeIfNull: false,
  )


  final num? vatAmount;



  @JsonKey(
    
    name: r'netPaid',
    required: false,
    includeIfNull: false,
  )


  final num? netPaid;



  @JsonKey(
    
    name: r'withholdingPercent',
    required: false,
    includeIfNull: false,
  )


  final num? withholdingPercent;



  @JsonKey(
    
    name: r'withholdingAmount',
    required: false,
    includeIfNull: false,
  )


  final num? withholdingAmount;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'issuerName',
    required: false,
    includeIfNull: false,
  )


  final String? issuerName;



  @JsonKey(
    
    name: r'issuerTaxId',
    required: false,
    includeIfNull: false,
  )


  final String? issuerTaxId;



  @JsonKey(
    
    name: r'recipientName',
    required: false,
    includeIfNull: false,
  )


  final String? recipientName;



  @JsonKey(
    
    name: r'recipientTaxId',
    required: false,
    includeIfNull: false,
  )


  final String? recipientTaxId;



  @JsonKey(
    
    name: r'recipientAddress',
    required: false,
    includeIfNull: false,
  )


  final String? recipientAddress;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'ugcCampaignId',
    required: false,
    includeIfNull: false,
  )


  final String? ugcCampaignId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is InvoiceView &&
      other.id == id &&
      other.number == number &&
      other.kind == kind &&
      other.issuedAt == issuedAt &&
      other.currency == currency &&
      other.gross == gross &&
      other.commissionTtc == commissionTtc &&
      other.commissionHt == commissionHt &&
      other.vatPercent == vatPercent &&
      other.vatAmount == vatAmount &&
      other.netPaid == netPaid &&
      other.withholdingPercent == withholdingPercent &&
      other.withholdingAmount == withholdingAmount &&
      other.description == description &&
      other.issuerName == issuerName &&
      other.issuerTaxId == issuerTaxId &&
      other.recipientName == recipientName &&
      other.recipientTaxId == recipientTaxId &&
      other.recipientAddress == recipientAddress &&
      other.bookingId == bookingId &&
      other.ugcCampaignId == ugcCampaignId;

    @override
    int get hashCode =>
        id.hashCode +
        number.hashCode +
        kind.hashCode +
        issuedAt.hashCode +
        currency.hashCode +
        gross.hashCode +
        commissionTtc.hashCode +
        commissionHt.hashCode +
        vatPercent.hashCode +
        vatAmount.hashCode +
        netPaid.hashCode +
        withholdingPercent.hashCode +
        withholdingAmount.hashCode +
        description.hashCode +
        issuerName.hashCode +
        issuerTaxId.hashCode +
        recipientName.hashCode +
        recipientTaxId.hashCode +
        recipientAddress.hashCode +
        bookingId.hashCode +
        ugcCampaignId.hashCode;

  factory InvoiceView.fromJson(Map<String, dynamic> json) => _$InvoiceViewFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

