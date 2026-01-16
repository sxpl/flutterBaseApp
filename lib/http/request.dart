import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:my_app/utils/app_log.dart';
import 'package:crypto/crypto.dart';
import '../mmkv/cache_object.dart';
import '../pages/user/user_pipeline.dart';
import '../utils/common_utils.dart';
import 'api_response.dart';
import 'app_exceptions.dart';

/// 请求封装
class Request<T> {
  Request(
    this.dio,
    this.path, {
    this.filePath,
    this.multiplePath,
    this.params,
    this.options,
    this.ignoreNavigateLogin = false,
    this.fieldName = 'img',
    this.onSendProgress, // 上传进度回调
    this.sendTimeout, // 发送超时时间
    this.receiveTimeout,
  });

  Dio dio;
  String path;
  String? filePath;
  List<String>? multiplePath;
  Map<String, dynamic>? params;
  Options? options;
  bool ignoreNavigateLogin;
  String fieldName = 'img';
  ProgressCallback? onSendProgress; // 上传进度回调
  Duration? sendTimeout; // 发送超时时间
  Duration? receiveTimeout;

  String get _cacheKey => _getCacheKey();

  ApiResponse<T> cache() {
    T? t = CacheObject.get<T>(key: _cacheKey, bindUid: true);
    return ApiResponse.cache(t);
  }

  Future<ApiResponse<T>> get({bool inCache = false}) async {
    try {
      Response<dynamic> response = await dio.get(path, queryParameters: params, options: options);
      ApiResponse<T> apiResponse = await _handleResponse(response);
      if (apiResponse.isOk() && (inCache)) {
        CacheObject.put(jsonEncode(apiResponse.data), key: _cacheKey, bindUid: true);
      }
      return apiResponse;
    } catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<T>> post({bool inCache = false, String contentType = Headers.jsonContentType}) async {
    try {
      options ??= Options();
      options?.headers?["content-type"] = contentType;
      options?.contentType = contentType;
      AppLog.d("Request.post()--options:${options?.contentType ?? ""}");
      Response<dynamic> response = await dio.post(path, data: params, options: options);
      ApiResponse<T> apiResponse = await _handleResponse(response);
      if (apiResponse.isOk() && (inCache)) {
        CacheObject.put(jsonEncode(apiResponse.data), key: _cacheKey, bindUid: true);
      }
      return apiResponse;
    } catch (e) {
      return _handleError(e);
    }
  }

  /// 上传单个图片
  Future<ApiResponse<T>> uploadImage({bool inCache = false}) async {
    try {
      // 创建文件对象
      File file = File(filePath!);
      // 检查文件是否存在
      if (!await file.exists()) {
        return ApiResponse.error(const AppException(-1, '文件不存在'));
      }
      // 创建 FormData
      FormData formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(filePath!, filename: filePath!.split('/').last),
        if (params != null) ...params!,
      });

      // 创建专门用于上传的 Options，设置更长的超时时间
      Options uploadOptions = (options?.copyWith() ?? Options()).copyWith(
        sendTimeout: sendTimeout ?? const Duration(minutes: 2), // 默认2分钟发送超时
        receiveTimeout: receiveTimeout ?? const Duration(minutes: 2), // 默认2分钟接收超时
      );

      var response = await dio.post(path, data: formData, options: uploadOptions, onSendProgress: onSendProgress);

      ApiResponse<T> apiResponse = await _handleResponse(response);
      if (apiResponse.isOk() && (inCache)) {
        CacheObject.put(jsonEncode(apiResponse.data), key: _cacheKey, bindUid: true);
      }
      return apiResponse;
    } catch (e) {
      return _handleError(e);
    }
  }

  /// 上传多张图片
  Future<ApiResponse<T>> uploadMultipleImage({bool inCache = false}) async {
    try {
      // 检查文件路径列表是否为空
      if (multiplePath == null || multiplePath!.isEmpty) {
        return ApiResponse.error(const AppException(-1, '文件路径列表为空'));
      }

      // 创建 MultipartFile 列表
      List<MultipartFile> multipartFiles = [];
      for (String filePath in multiplePath!) {
        File file = File(filePath);
        if (await file.exists()) {
          multipartFiles.add(await MultipartFile.fromFile(filePath, filename: filePath.split('/').last));
        }
      }

      // 检查是否有有效文件
      if (multipartFiles.isEmpty) {
        return ApiResponse.error(const AppException(-1, '没有有效的文件可供上传'));
      }

      // 创建 FormData
      Map<String, dynamic> formDataMap = {fieldName: multipartFiles, if (params != null) ...params!};
      // 创建专门用于上传的 Options，设置更长的超时时间
      Options uploadOptions = (options?.copyWith() ?? Options()).copyWith(
        sendTimeout: sendTimeout ?? const Duration(minutes: 2), // 默认2分钟发送超时
        receiveTimeout: receiveTimeout ?? const Duration(minutes: 2), // 默认2分钟接收超时
      );
      FormData formData = FormData.fromMap(formDataMap);

      var response = await dio.post(path, data: formData, options: uploadOptions, onSendProgress: onSendProgress);

      ApiResponse<T> apiResponse = await _handleResponse(response);
      if (apiResponse.isOk() && (inCache)) {
        CacheObject.put(jsonEncode(apiResponse.data), key: _cacheKey, bindUid: true);
      }
      return apiResponse;
    } catch (e) {
      return _handleError(e);
    }
  }

  String _getCacheKey() {
    String urlKey = "$path${params.toString()}";
    var content = const Utf8Encoder().convert(urlKey);
    String cacheKey = md5.convert(content).toString();
    return cacheKey;
  }

  // 处理响应
  Future<ApiResponse<T>> _handleResponse(Response<dynamic> response) async {
    AppLog.d("Request.handleResponse()--statusCode:${response.statusCode}--statusMessage:${response.statusMessage}");
    final statusCode = response.statusCode;
    if (statusCode == 200) {
      try {
        ApiResponse<T> apiResponse = ApiResponse.completed(response);
        return apiResponse;
      } catch (e) {
        AppLog.d("Request._handleResponse()--error:$e");
        return ApiResponse.error(AppException(-1, e.toString()), dioResponse: response);
      }
    } else {
      if (statusCode == 401) {
        await UserPipeline.instance.initToken();
      }
      return ApiResponse.error(AppException(statusCode ?? -1, response.statusMessage ?? 'Unknown error'));
    }
  }

  // 处理错误
  Future<ApiResponse<T>> _handleError(dynamic e) async {
    bool network = await CommonUtils.isConnectivity();
    AppLog.d("Request.handleError()--network:$network");
    if (network) {
      return ApiResponse.error(e is DioException ? AppException.create(e, path: path) : AppException(-1, e.toString()));
    } else {
      return ApiResponse.error(AppException(0, "网络不可用，请检查手机是否联网"));
    }
  }
}
