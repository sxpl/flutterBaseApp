import 'dart:io';

import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:my_app/http/config.dart';

/// 请求头拦截器
class HeaderInterceptor extends Interceptor {
  // 缓存 locale 值
  String? _cachedLocale;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (Config.hitInterceptor(options)) {
      Map<String, dynamic> headers = {
        'Content-Type': 'application/json; charset=utf-8',
        'Accept': 'application/json',
        'device-id': 'unknown-device-id',
        'device-type': Platform.isIOS ? 'ios' : 'android',
        'x-req-encrypt': '0',
        'app-version': '1.0.0',
        'language': _cachedLocale ??= _getCurrentLocale(),
      };
      options.headers.addAll(headers);
    }
    super.onRequest(options, handler);
  }

  /// 获取当前语言环境
  String _getCurrentLocale() {
    final locale = Intl.getCurrentLocale();

    const localeMap = {
      'zh_CN': 'zh-cn',
      'zh_TW': 'zh-tw',
      'pt_BR': 'pt-br',
      'pl_PL': 'pl-pl',
      'vi': 'vi',
      'vi_VN': 'vi',
      'id_ID': 'id',
      'id': 'id',
      'ar_SA': 'ar',
      'fr_FR': 'fr',
      'nl_NL': 'nl',
      'it_IT': 'it',
      'es_ES': 'es',
      'de_DE': 'de',
      'ja_JP': 'ja',
      'ko_KR': 'ko',
      'th_TH': 'th',
      'fil_PH': 'fil',
    };
    return localeMap[locale] ?? 'en';
  }
}
