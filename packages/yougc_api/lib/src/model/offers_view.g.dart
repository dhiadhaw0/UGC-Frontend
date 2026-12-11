// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offers_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OffersView _$OffersViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OffersView', json, ($checkedConvert) {
      final val = OffersView(
        queued: $checkedConvert('queued', (v) => (v as num?)?.toInt()),
        alreadyQueuedOrSent: $checkedConvert(
          'alreadyQueuedOrSent',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$OffersViewToJson(OffersView instance) =>
    <String, dynamic>{
      'queued': ?instance.queued,
      'alreadyQueuedOrSent': ?instance.alreadyQueuedOrSent,
    };
