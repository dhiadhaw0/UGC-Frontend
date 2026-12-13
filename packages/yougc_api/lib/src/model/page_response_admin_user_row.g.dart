// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_admin_user_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageResponseAdminUserRow _$PageResponseAdminUserRowFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PageResponseAdminUserRow', json, ($checkedConvert) {
  final val = PageResponseAdminUserRow(
    content: $checkedConvert(
      'content',
      (v) => (v as List<dynamic>?)
          ?.map((e) => AdminUserRow.fromJson(e as Map<String, dynamic>))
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

Map<String, dynamic> _$PageResponseAdminUserRowToJson(
  PageResponseAdminUserRow instance,
) => <String, dynamic>{
  'content': ?instance.content?.map((e) => e.toJson()).toList(),
  'page': ?instance.page,
  'size': ?instance.size,
  'totalElements': ?instance.totalElements,
  'totalPages': ?instance.totalPages,
};
