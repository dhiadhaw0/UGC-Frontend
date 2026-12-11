// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_dispute_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageResponseDisputeView _$PageResponseDisputeViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PageResponseDisputeView', json, ($checkedConvert) {
  final val = PageResponseDisputeView(
    content: $checkedConvert(
      'content',
      (v) => (v as List<dynamic>?)
          ?.map((e) => DisputeView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    page: $checkedConvert('page', (v) => (v as num?)?.toInt()),
    size: $checkedConvert('size', (v) => (v as num?)?.toInt()),
    totalElements: $checkedConvert(
      'totalElements',
      (v) => (v as num?)?.toInt(),
    ),
    totalPages: $checkedConvert('totalPages', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$PageResponseDisputeViewToJson(
  PageResponseDisputeView instance,
) => <String, dynamic>{
  'content': ?instance.content?.map((e) => e.toJson()).toList(),
  'page': ?instance.page,
  'size': ?instance.size,
  'totalElements': ?instance.totalElements,
  'totalPages': ?instance.totalPages,
};
