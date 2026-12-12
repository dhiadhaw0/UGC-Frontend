//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum InvoiceKind {
      @JsonValue(r'COMMISSION_INVOICE')
      COMMISSION_INVOICE(r'COMMISSION_INVOICE'),
      @JsonValue(r'PAYOUT_STATEMENT')
      PAYOUT_STATEMENT(r'PAYOUT_STATEMENT'),
      @JsonValue(r'WITHHOLDING_CERTIFICATE')
      WITHHOLDING_CERTIFICATE(r'WITHHOLDING_CERTIFICATE'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const InvoiceKind(this.value);

  final String value;

  @override
  String toString() => value;
}
