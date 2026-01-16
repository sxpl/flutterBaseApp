// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resp_login.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RespLogin _$RespLoginFromJson(Map<String, dynamic> json) => RespLogin(
  token: json['token'] as String?,
  user:
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RespLoginToJson(RespLogin instance) => <String, dynamic>{
  'token': instance.token,
  'user': instance.user?.toJson(),
};
