import 'dart:convert';

import 'package:my_app/utils/app_log.dart';

import '../../mmkv/data_store.dart';
import '../../mmkv/key_dat_store.dart';
import '../../model/user.dart';

class UserPipeline {
  String? token;
  User user = User();
  static final UserPipeline _instance = UserPipeline._internal();

  static UserPipeline get instance {
    return _instance;
  }

  UserPipeline._internal() {
    var userJson = DataStore.instance.getString(KeyDataStore.user, temporary: true);
    user = userJson.isEmpty ? User() : User.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
    token = DataStore.instance.getString(KeyDataStore.token, temporary: true);
  }

  void setUser(String token, User user) {
    this.user = user;
    this.token = token;
    AppLog.d("setUser()--user:${user.hashCode}");
    DataStore.instance.putString(KeyDataStore.token, token, true);
    DataStore.instance.putString(KeyDataStore.user, jsonEncode(user.toJson()), true);
  }

  Future<void> clear() async {
    token = "";
    user = User();
    AppLog.d("clear()--user:$user");
    DataStore.instance.putString(KeyDataStore.token, "", true);
    DataStore.instance.putString(KeyDataStore.user, "", true);
    await UserPipeline.instance.initToken();
  }

  Future<void> initToken({bool isLogin = false}) async {}
}
