import 'package:dio/dio.dart';

import 'config.dart';

/// 参数拦截器
class ParamsInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (Config.hitInterceptor(options)) {
      // 如果数据是 FormData 类型，跳过参数处理
      if (options.data is FormData) {
        // 可以在这里添加特定于文件上传的处理逻辑（如果需要）
        return handler.next(options);
      }
      Map<String, dynamic> commonParams = {"dmf": ""};
      if (options.method == "GET") {
        options.queryParameters.addAll(commonParams);
      } else if (options.method == "POST") {
        final originalData = options.data as Map<String, dynamic>? ?? <String, dynamic>{};
        options.data = {'data': originalData, ...commonParams};
      }
    }
    super.onRequest(options, handler);
  }
}
