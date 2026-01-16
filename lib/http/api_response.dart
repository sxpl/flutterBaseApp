import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../model/resp_login.dart';
import '../model/user.dart';
import '../utils/app_log.dart';
import 'app_exceptions.dart';

/// 响应数据泛型封装类
class ApiResponse<T> {
  Response<dynamic>? dioResponse;
  int code = 0;
  String message = "";
  int? statusCode = 0;
  int errorCode = 0;
  dynamic response;
  Map<String, dynamic> data = {};
  AppException? _exception;
  T? t;

  // 构造函数，处理完成的响应
  ApiResponse.completed(this.dioResponse) {
    if (dioResponse?.data is Map<String, dynamic> || dioResponse?.data is List<dynamic>) {
      response = dioResponse?.data;
    } else {
      response = jsonDecode(dioResponse?.data as String? ?? "");
    }
    statusCode = dioResponse?.statusCode;
    if (response is Map<String, dynamic>) {
      code = response["code"] as int? ?? 0;
      message = response["error_msg"] as String? ?? "";
      data = response["data"] as Map<String, dynamic>? ?? {};
      if (isOk(ignoreT: true)) t = fromJson<T>(data, T);
    }
  }

  // 构造函数，处理缓存的响应
  ApiResponse.cache(this.t) {
    this.code = t == null ? 0 : 200;
  }

  // 构造函数，处理错误的响应
  ApiResponse.error(this._exception, {this.dioResponse}) {
    errorCode = _exception?.code ?? 0;
    message = _exception?.message ?? "";
    debugPrint(toString());
  }

  // 构造函数，处理成功但无数据的响应
  ApiResponse.success(this.t) {
    this.code = 200;
  }

  // 构造函数，处理额外错误的响应
  ApiResponse.extra(this.errorCode, this.message) {
    debugPrint(toString());
  }

  // 判断响应是否成功
  bool isOk({bool ignoreT = false}) {
    return code == 200 && (ignoreT ? true : t != null);
  }

  // 判断是否有响应数据
  bool isResponse() {
    return dioResponse != null;
  }

  AppException get exception => _exception ?? AppException(errorCode, message);

  @override
  String toString() {
    return "code:$code,errorCode:$errorCode,errorDesc:$message";
  }
}

// 根据类型反序列化JSON数据
T fromJson<T>(Map<String, dynamic> result, Type type) {
  AppLog.d("fromJson()--type:$type");
  if (type == RespLogin) {
    return RespLogin.fromJson(result) as T;
  } else if (type == User) {
    return User.fromJson(result) as T;
  } else {
    return result as T;
  }
}
