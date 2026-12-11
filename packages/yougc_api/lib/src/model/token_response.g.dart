// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TokenResponse', json, ($checkedConvert) {
      final val = TokenResponse(
        accessToken: $checkedConvert('accessToken', (v) => v as String?),
        refreshToken: $checkedConvert('refreshToken', (v) => v as String?),
        tokenType: $checkedConvert('tokenType', (v) => v as String?),
        expiresIn: $checkedConvert('expiresIn', (v) => (v as num?)?.toInt()),
        user: $checkedConvert(
          'user',
          (v) =>
              v == null ? null : UserView.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TokenResponseToJson(TokenResponse instance) =>
    <String, dynamic>{
      'accessToken': ?instance.accessToken,
      'refreshToken': ?instance.refreshToken,
      'tokenType': ?instance.tokenType,
      'expiresIn': ?instance.expiresIn,
      'user': ?instance.user?.toJson(),
    };
