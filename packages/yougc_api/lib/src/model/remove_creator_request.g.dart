// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_creator_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RemoveCreatorRequest _$RemoveCreatorRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RemoveCreatorRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['reason']);
  final val = RemoveCreatorRequest(
    reason: $checkedConvert('reason', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$RemoveCreatorRequestToJson(
  RemoveCreatorRequest instance,
) => <String, dynamic>{'reason': instance.reason};
