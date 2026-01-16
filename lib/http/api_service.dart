import 'dart:io';

import 'package:dio/dio.dart';
import 'package:my_app/http/params_interceptor.dart';
import 'package:my_app/http/request.dart';

import 'api_response.dart';
import 'app_exceptions.dart';
import 'config.dart';
import 'header_interceptor.dart';
import 'log_interceptor.dart';

/// API 服务类
class ApiService {
  // 超时时间
  static const Duration connectTimeout = Duration(milliseconds: 10000);

  // 接收超时时间
  static const Duration receiveTimeout = Duration(milliseconds: 10000);

  static final ApiService instance = ApiService._internal();

  factory ApiService() => instance;

  String Function(Uri url)? findProxy;
  Dio dio = Dio();
  String proxy = 'DIRECT';

  // 初始化
  ApiService._internal() {
    dio.options
      ..baseUrl = Config.baseUrl
      ..connectTimeout = connectTimeout
      ..receiveTimeout = receiveTimeout
      ..validateStatus = (int? status) {
        return status != null && status > 0;
      };
    dio.interceptors.add(HeaderInterceptor());
    dio.interceptors.add(ParamsInterceptor());
    dio.interceptors.add(LoggerInterceptor(requestBody: true));
  }

  /// 创建请求
  Request<T> request<T>(String path, {Map<String, dynamic>? params, Options? options}) {
    return Request<T>(dio, path, params: params, options: options);
  }

  /// 上传单个图片
  Request<T> uploadImage<T>(
    String path, {
    String? filePath,
    Map<String, dynamic>? params,
    String fieldName = 'img', // 表单字段名
    Options? options,
    ProgressCallback? onSendProgress, // 上传进度回调
    Duration? sendTimeout, // 发送超时时间
    Duration? receiveTimeout, // 接收超时时间
  }) {
    return Request<T>(
      dio,
      path,
      filePath: filePath,
      params: params,
      options: options,
      fieldName: fieldName,
      onSendProgress: onSendProgress,
      sendTimeout: sendTimeout,
      receiveTimeout: receiveTimeout,
    );
  }

  /// 上传多个图片
  Request<T> uploadMultipleImage<T>(
    String path, {
    List<String>? multiplePath,
    Map<String, dynamic>? params,
    String fieldName = 'img', // 表单字段名
    Options? options,
    ProgressCallback? onSendProgress, // 上传进度回调
    Duration? sendTimeout, // 发送超时时间
    Duration? receiveTimeout, // 接收超时时间
  }) {
    return Request<T>(
      dio,
      path,
      multiplePath: multiplePath,
      params: params,
      options: options,
      fieldName: fieldName,
      onSendProgress: onSendProgress,
      sendTimeout: sendTimeout,
      receiveTimeout: receiveTimeout,
    );
  }

  /// 下载文件
  Future<ApiResponse<String>> download(
    String path,
    String savePath, {
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onReceiveProgress,
    Options? options,
    int receivedBytes = 0,
  }) async {
    try {
      var targetOptions = options ?? Options();
      if (targetOptions.extra == null) {
        targetOptions.extra = {Config.ignoreInterceptor: true};
      } else {
        targetOptions.extra?[Config.ignoreInterceptor] = true;
      }
      var response = await dio.download(
        path,
        savePath,
        queryParameters: queryParameters,
        onReceiveProgress: onReceiveProgress,
        options:
            targetOptions
              ..receiveTimeout = const Duration()
              ..headers = {HttpHeaders.rangeHeader: 'bytes=$receivedBytes-'},
      );
      if (response.statusCode == 200) {
        return ApiResponse.success(savePath);
      } else {
        return ApiResponse.error(AppException.create(response as DioException));
      }
    } catch (e) {
      if (e is DioException) {
        return ApiResponse.error(AppException.create(e));
      } else {
        return ApiResponse.error(AppException.create(DioException(requestOptions: RequestOptions(path: path), error: e)));
      }
    }
  }
}
