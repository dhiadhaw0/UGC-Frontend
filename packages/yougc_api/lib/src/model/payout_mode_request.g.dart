// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout_mode_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayoutModeRequest _$PayoutModeRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PayoutModeRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['mode']);
      final val = PayoutModeRequest(
        mode: $checkedConvert(
          'mode',
          (v) => $enumDecode(
            _$PayoutModeEnumMap,
            v,
            unknownValue: PayoutMode.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PayoutModeRequestToJson(PayoutModeRequest instance) =>
    <String, dynamic>{'mode': _$PayoutModeEnumMap[instance.mode]!};

const _$PayoutModeEnumMap = {
  PayoutMode.STRIPE: 'STRIPE',
  PayoutMode.WALLET: 'WALLET',
  PayoutMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};
