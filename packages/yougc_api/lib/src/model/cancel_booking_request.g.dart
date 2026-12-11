// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_booking_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelBookingRequest _$CancelBookingRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CancelBookingRequest', json, ($checkedConvert) {
  final val = CancelBookingRequest(
    reason: $checkedConvert('reason', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$CancelBookingRequestToJson(
  CancelBookingRequest instance,
) => <String, dynamic>{'reason': ?instance.reason};
