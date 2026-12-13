// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_documents.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeDocuments _$AdminHomeDocumentsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeDocuments', json, ($checkedConvert) {
      final val = AdminHomeDocuments(
        commissionInvoices: $checkedConvert(
          'commissionInvoices',
          (v) => (v as num?)?.toInt(),
        ),
        payoutStatements: $checkedConvert(
          'payoutStatements',
          (v) => (v as num?)?.toInt(),
        ),
        withholdingCertificates: $checkedConvert(
          'withholdingCertificates',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeDocumentsToJson(AdminHomeDocuments instance) =>
    <String, dynamic>{
      'commissionInvoices': ?instance.commissionInvoices,
      'payoutStatements': ?instance.payoutStatements,
      'withholdingCertificates': ?instance.withholdingCertificates,
    };
