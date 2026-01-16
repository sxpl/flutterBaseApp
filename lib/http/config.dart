import 'package:dio/dio.dart';

class Config {
  static const release = false;
  static String ignoreInterceptor = "ignoreInterceptor";
  static const baseUrlDev = 'https://pn-api-dev.boosterlabs.xyz';
  static const baseUrlProd = 'https://api.pl-news.club';
  static String baseUrl = release ? baseUrlProd : baseUrlDev;

  static bool hitInterceptor(RequestOptions options) {
    bool ignore = options.extra[ignoreInterceptor] as bool? ?? false;
    return !ignore;
  }
}
