// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm_shortlist_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfirmShortlistRequest _$ConfirmShortlistRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ConfirmShortlistRequest', json, ($checkedConvert) {
  final val = ConfirmShortlistRequest(
    creatorIds: $checkedConvert(
      'creatorIds',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ConfirmShortlistRequestToJson(
  ConfirmShortlistRequest instance,
) => <String, dynamic>{'creatorIds': ?instance.creatorIds};
