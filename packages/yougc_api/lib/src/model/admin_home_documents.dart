//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_documents.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeDocuments {
  /// Returns a new [AdminHomeDocuments] instance.
  AdminHomeDocuments({

     this.commissionInvoices,

     this.payoutStatements,

     this.withholdingCertificates,
  });

  @JsonKey(
    
    name: r'commissionInvoices',
    required: false,
    includeIfNull: false,
  )


  final int? commissionInvoices;



  @JsonKey(
    
    name: r'payoutStatements',
    required: false,
    includeIfNull: false,
  )


  final int? payoutStatements;



  @JsonKey(
    
    name: r'withholdingCertificates',
    required: false,
    includeIfNull: false,
  )


  final int? withholdingCertificates;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeDocuments &&
      other.commissionInvoices == commissionInvoices &&
      other.payoutStatements == payoutStatements &&
      other.withholdingCertificates == withholdingCertificates;

    @override
    int get hashCode =>
        commissionInvoices.hashCode +
        payoutStatements.hashCode +
        withholdingCertificates.hashCode;

  factory AdminHomeDocuments.fromJson(Map<String, dynamic> json) => _$AdminHomeDocumentsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeDocumentsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

