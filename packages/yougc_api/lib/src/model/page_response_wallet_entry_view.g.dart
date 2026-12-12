// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_wallet_entry_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageResponseWalletEntryView _$PageResponseWalletEntryViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PageResponseWalletEntryView', json, ($checkedConvert) {
  final val = PageResponseWalletEntryView(
    content: $checkedConvert(
      'content',
      (v) => (v as List<dynamic>?)
          ?.map((e) => WalletEntryView.fromJson(e as Map<String, dynamic>))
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

Map<String, dynamic> _$PageResponseWalletEntryViewToJson(
  PageResponseWalletEntryView instance,
) => <String, dynamic>{
  'content': ?instance.content?.map((e) => e.toJson()).toList(),
  'page': ?instance.page,
  'size': ?instance.size,
  'totalElements': ?instance.totalElements,
  'totalPages': ?instance.totalPages,
};
