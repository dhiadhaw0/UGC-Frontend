// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplicationView _$ApplicationViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ApplicationView', json, ($checkedConvert) {
      final val = ApplicationView(
        id: $checkedConvert('id', (v) => v as String?),
        jobId: $checkedConvert('jobId', (v) => v as String?),
        jobTitle: $checkedConvert('jobTitle', (v) => v as String?),
        jobStatus: $checkedConvert(
          'jobStatus',
          (v) => $enumDecodeNullable(
            _$JobStatusEnumMap,
            v,
            unknownValue: JobStatus.unknownDefaultOpenApi,
          ),
        ),
        brandName: $checkedConvert('brandName', (v) => v as String?),
        creator: $checkedConvert(
          'creator',
          (v) => v == null
              ? null
              : MarketplaceCreatorView.fromJson(v as Map<String, dynamic>),
        ),
        price: $checkedConvert('price', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        deliveryDays: $checkedConvert(
          'deliveryDays',
          (v) => (v as num?)?.toInt(),
        ),
        message: $checkedConvert('message', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ApplicationStatusEnumMap,
            v,
            unknownValue: ApplicationStatus.unknownDefaultOpenApi,
          ),
        ),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ApplicationViewToJson(ApplicationView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'jobId': ?instance.jobId,
      'jobTitle': ?instance.jobTitle,
      'jobStatus': ?_$JobStatusEnumMap[instance.jobStatus],
      'brandName': ?instance.brandName,
      'creator': ?instance.creator?.toJson(),
      'price': ?instance.price,
      'currency': ?instance.currency,
      'deliveryDays': ?instance.deliveryDays,
      'message': ?instance.message,
      'status': ?_$ApplicationStatusEnumMap[instance.status],
      'bookingId': ?instance.bookingId,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$JobStatusEnumMap = {
  JobStatus.OPEN: 'OPEN',
  JobStatus.CLOSED: 'CLOSED',
  JobStatus.FILLED: 'FILLED',
  JobStatus.CANCELLED: 'CANCELLED',
  JobStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ApplicationStatusEnumMap = {
  ApplicationStatus.SUBMITTED: 'SUBMITTED',
  ApplicationStatus.SHORTLISTED: 'SHORTLISTED',
  ApplicationStatus.ACCEPTED: 'ACCEPTED',
  ApplicationStatus.REJECTED: 'REJECTED',
  ApplicationStatus.WITHDRAWN: 'WITHDRAWN',
  ApplicationStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
