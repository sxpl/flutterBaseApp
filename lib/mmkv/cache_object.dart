import 'dart:convert';

import 'package:my_app/utils/app_log.dart';

import '../http/api_response.dart';
import '../pages/user/user_pipeline.dart';
import 'data_store.dart';

/// 对象缓存工具类
class CacheObject {
  // 获取缓存
  static T? get<T>({required String key, bool bindUid = false, String appendKey = ""}) {
    try {
      Type type = T;
      String keyTemp = key;
      if (bindUid) keyTemp += "${UserPipeline.instance.user.accountId}";
      keyTemp += appendKey;
      String json = DataStore.instance.getString(keyTemp);
      AppLog.d("CacheObject.get()--$keyTemp");
      if (json.isEmpty) return null;
      return fromJson<T>(jsonDecode(json) as Map<String, dynamic>, type);
    } catch (e) {
      AppLog.d("CacheObject.get()--error:$e");
      return null;
    }
  }

  // 存储缓存
  static void put(dynamic any, {required String key, bool bindUid = false, String appendKey = ""}) {
    String keyTemp = key;
    if (bindUid) keyTemp += "${UserPipeline.instance.user.accountId}";
    keyTemp += appendKey;
    AppLog.d("CacheObject.put()--$keyTemp");
    DataStore.instance.putString(keyTemp, any.toString());
  }
}
