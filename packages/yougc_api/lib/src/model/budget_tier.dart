//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum BudgetTier {
      @JsonValue(r'BUDGET_FRIENDLY')
      BUDGET_FRIENDLY(r'BUDGET_FRIENDLY'),
      @JsonValue(r'STANDARD')
      STANDARD(r'STANDARD'),
      @JsonValue(r'PREMIUM')
      PREMIUM(r'PREMIUM'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const BudgetTier(this.value);

  final String value;

  @override
  String toString() => value;
}
