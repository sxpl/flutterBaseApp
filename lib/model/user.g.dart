// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'] as String?,
  accountSource: _toInt(json['account_source']),
  accountId: json['account_id'] as String?,
  username: json['username'] as String?,
  avatar: json['avatar'] as String?,
  email: json['email'] as String?,
  completed: _toInt(json['completed']),
  handle: _toInt(json['handle']),
  deviceId: json['device_id']?.toString(),
  deviceType: json['device_type'] as String?,
  ipAddr: json['ip_addr'] as String?,
  ipCountry: json['ip_country'] as String?,
  language: json['language'] as String?,
  appVersion: _toInt(json['app_version']),
  deleted: _toInt(json['deleted']),
  twitterId: json['twitter_id'] as String?,
  twitterName: json['twitter_name'] as String?,
  twitterUsername: json['twitter_username'] as String?,
  twitterAccessToken: json['twitter_access_token'] as String?,
  twitterRefreshToken: json['twitter_refresh_token'] as String?,
  twitterBindTs: _toInt(json['twitter_bind_ts']),
  twitterProfileImageUrl: json['twitter_profile_image_url'] as String?,
  walletChain: json['wallet_chain'] as String?,
  walletAddress: json['wallet_address'] as String?,
  bnoInitPointsClaimed: _toInt(json['bno_init_points_claimed']),
  bnoSignalGroupMember: _toInt(json['bno_signal_group_member']),
  bnoCommunityGroupMember: _toInt(json['bno_community_group_member']),
  isSuspicious: json['is_suspicious'] as bool?,
  isFrozen: json['is_frozen'] as bool?,
  dailyGepSignalTimes: _toInt(json['daily_gep_signal_times']),
  ancestorId: json['ancestor_id'] as String?,
  bzAncestorId: json['bz_ancestor_id'] as String?,
  createTs: _toInt(json['create_ts']),
  updateTs: _toInt(json['update_ts']),
  points: json['points'] as String?,
  referralCode: json['referral_code'] as String?,
  cmsHandle: json['cms_handle'] as String?,
  invitor: json['invitor'] as String?,
  invitorId: json['invitor_id'] as String?,
  invitorAvatar: json['invitor_avatar'] as String?,
  twitterAuthLink: json['twitter_auth_link'] as String?,
);

int? _toInt(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'account_source': instance.accountSource,
  'account_id': instance.accountId,
  'username': instance.username,
  'avatar': instance.avatar,
  'email': instance.email,
  'completed': instance.completed,
  'handle': instance.handle,
  'device_id': instance.deviceId,
  'device_type': instance.deviceType,
  'ip_addr': instance.ipAddr,
  'ip_country': instance.ipCountry,
  'language': instance.language,
  'app_version': instance.appVersion,
  'deleted': instance.deleted,
  'twitter_id': instance.twitterId,
  'twitter_name': instance.twitterName,
  'twitter_username': instance.twitterUsername,
  'twitter_access_token': instance.twitterAccessToken,
  'twitter_refresh_token': instance.twitterRefreshToken,
  'twitter_bind_ts': instance.twitterBindTs,
  'twitter_profile_image_url': instance.twitterProfileImageUrl,
  'wallet_chain': instance.walletChain,
  'wallet_address': instance.walletAddress,
  'bno_init_points_claimed': instance.bnoInitPointsClaimed,
  'bno_signal_group_member': instance.bnoSignalGroupMember,
  'bno_community_group_member': instance.bnoCommunityGroupMember,
  'is_suspicious': instance.isSuspicious,
  'is_frozen': instance.isFrozen,
  'daily_gep_signal_times': instance.dailyGepSignalTimes,
  'ancestor_id': instance.ancestorId,
  'bz_ancestor_id': instance.bzAncestorId,
  'create_ts': instance.createTs,
  'update_ts': instance.updateTs,
  'points': instance.points,
  'referral_code': instance.referralCode,
  'cms_handle': instance.cmsHandle,
  'invitor': instance.invitor,
  'invitor_id': instance.invitorId,
  'invitor_avatar': instance.invitorAvatar,
  'twitter_auth_link': instance.twitterAuthLink,
};
