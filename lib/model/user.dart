import 'package:json_annotation/json_annotation.dart';
part 'user.g.dart';

@JsonSerializable(explicitToJson: true, fieldRename: FieldRename.snake)
class User {
  String? id;
  int? accountSource;
  String? accountId;
  String? username;
  String? avatar;
  String? email;
  int? completed;
  int? handle;
  String? deviceId;
  String? deviceType;
  String? ipAddr;
  String? ipCountry;
  String? language;
  int? appVersion;
  int? deleted;
  String? twitterId;
  String? twitterName;
  String? twitterUsername;
  String? twitterAccessToken;
  String? twitterRefreshToken;
  int? twitterBindTs;
  String? twitterProfileImageUrl;
  String? walletChain;
  String? walletAddress;
  int? bnoInitPointsClaimed;
  int? bnoSignalGroupMember;
  int? bnoCommunityGroupMember;
  bool? isSuspicious;
  bool? isFrozen;
  int? dailyGepSignalTimes;
  String? ancestorId;
  String? bzAncestorId;
  int? createTs;
  int? updateTs;
  String? points;
  String? referralCode;
  String? cmsHandle;
  String? invitor;
  String? invitorId;
  String? invitorAvatar;
  String? twitterAuthLink;

  User({
    this.id,
    this.accountSource,
    this.accountId,
    this.username,
    this.avatar,
    this.email,
    this.completed,
    this.handle,
    this.deviceId,
    this.deviceType,
    this.ipAddr,
    this.ipCountry,
    this.language,
    this.appVersion,
    this.deleted,
    this.twitterId,
    this.twitterName,
    this.twitterUsername,
    this.twitterAccessToken,
    this.twitterRefreshToken,
    this.twitterBindTs,
    this.twitterProfileImageUrl,
    this.walletChain,
    this.walletAddress,
    this.bnoInitPointsClaimed,
    this.bnoSignalGroupMember,
    this.bnoCommunityGroupMember,
    this.isSuspicious,
    this.isFrozen,
    this.dailyGepSignalTimes,
    this.ancestorId,
    this.bzAncestorId,
    this.createTs,
    this.updateTs,
    this.points,
    this.referralCode,
    this.cmsHandle,
    this.invitor,
    this.invitorId,
    this.invitorAvatar,
    this.twitterAuthLink,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
