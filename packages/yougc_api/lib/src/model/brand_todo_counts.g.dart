// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_todo_counts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandTodoCounts _$BrandTodoCountsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BrandTodoCounts', json, ($checkedConvert) {
      final val = BrandTodoCounts(
        deliveriesToReview: $checkedConvert(
          'deliveriesToReview',
          (v) => (v as num?)?.toInt(),
        ),
        contentsToReview: $checkedConvert(
          'contentsToReview',
          (v) => (v as num?)?.toInt(),
        ),
        applicationsToReview: $checkedConvert(
          'applicationsToReview',
          (v) => (v as num?)?.toInt(),
        ),
        quotesOffered: $checkedConvert(
          'quotesOffered',
          (v) => (v as num?)?.toInt(),
        ),
        bookingsToPay: $checkedConvert(
          'bookingsToPay',
          (v) => (v as num?)?.toInt(),
        ),
        contractsToSign: $checkedConvert(
          'contractsToSign',
          (v) => (v as num?)?.toInt(),
        ),
        meetingsNext24h: $checkedConvert(
          'meetingsNext24h',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BrandTodoCountsToJson(BrandTodoCounts instance) =>
    <String, dynamic>{
      'deliveriesToReview': ?instance.deliveriesToReview,
      'contentsToReview': ?instance.contentsToReview,
      'applicationsToReview': ?instance.applicationsToReview,
      'quotesOffered': ?instance.quotesOffered,
      'bookingsToPay': ?instance.bookingsToPay,
      'contractsToSign': ?instance.contractsToSign,
      'meetingsNext24h': ?instance.meetingsNext24h,
    };
