import 'package:dio/dio.dart';

/// 网络异常基类 封装网络请求过程中的各种异常情况
class AppException implements Exception {
  final String message;
  final int code;

  const AppException(this.code, this.message);

  @override
  String toString() => '$code | $message';

  /// 获取错误码
  int getCode() => code;

  /// 获取错误信息
  String getError() => message;

  factory AppException.create(DioException ex, {String? path}) {
    switch (ex.type) {
      case DioExceptionType.cancel:
        return const BadRequestException(-1, "Request cancelled");
      case DioExceptionType.connectionTimeout:
        return const BadRequestException(-1, "Connect timeout");
      case DioExceptionType.sendTimeout:
        return const BadRequestException(-1, "Send timeout");
      case DioExceptionType.receiveTimeout:
        return const BadRequestException(-1, "Response timeout");
      case DioExceptionType.badResponse:
        return _handleBadResponse(ex);
      default:
        return const AppException(-1, 'Unknown error');
    }
  }

  /// 处理错误响应
  static AppException _handleBadResponse(DioException ex) {
    try {
      final errorCode = ex.response?.statusCode;
      return _createExceptionByStatusCode(errorCode);
    } catch (e) {
      return const AppException(-1, 'Unknown error');
    }
  }

  /// 根据状态码创建对应异常
  static AppException _createExceptionByStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return const BadRequestException(400, "Bad request");
      case 401:
        return const UnauthorisedException(401, "Unauthorised");
      case 403:
        return const BadRequestException(403, "Rejected");
      case 404:
        return const BadRequestException(404, "404 not found");
      case 405:
        return const BadRequestException(405, "Method not allowed");
      case 500:
        return const BadRequestException(500, "Server error");
      case 502:
        return const BadRequestException(502, "Bad gateway");
      case 503:
        return const BadRequestException(503, "Service unavailable");
      case 505:
        return const BadRequestException(505, "HTTP version not supported");
      default:
        return const BadRequestException(400, "Not supported");
    }
  }
}

/// 请求错误异常
class BadRequestException extends AppException {
  const BadRequestException(super.code, super.message);
}

/// 未授权异常
class UnauthorisedException extends AppException {
  const UnauthorisedException(super.code, super.message);
}
