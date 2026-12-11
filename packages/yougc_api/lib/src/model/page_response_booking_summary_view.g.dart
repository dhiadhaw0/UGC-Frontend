// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_booking_summary_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageResponseBookingSummaryView _$PageResponseBookingSummaryViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PageResponseBookingSummaryView', json, ($checkedConvert) {
  final val = PageResponseBookingSummaryView(
    content: $checkedConvert(
      'content',
      (v) => (v as List<dynamic>?)
          ?.map((e) => BookingSummaryView.fromJson(e as Map<String, dynamic>))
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

Map<String, dynamic> _$PageResponseBookingSummaryViewToJson(
  PageResponseBookingSummaryView instance,
) => <String, dynamic>{
  'content': ?instance.content?.map((e) => e.toJson()).toList(),
  'page': ?instance.page,
  'size': ?instance.size,
  'totalElements': ?instance.totalElements,
  'totalPages': ?instance.totalPages,
};
