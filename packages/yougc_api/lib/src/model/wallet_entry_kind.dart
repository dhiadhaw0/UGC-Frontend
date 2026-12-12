//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum WalletEntryKind {
      @JsonValue(r'CREDIT_RELEASE')
      CREDIT_RELEASE(r'CREDIT_RELEASE'),
      @JsonValue(r'WITHDRAWAL_HOLD')
      WITHDRAWAL_HOLD(r'WITHDRAWAL_HOLD'),
      @JsonValue(r'WITHDRAWAL_RETURN')
      WITHDRAWAL_RETURN(r'WITHDRAWAL_RETURN'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const WalletEntryKind(this.value);

  final String value;

  @override
  String toString() => value;
}
