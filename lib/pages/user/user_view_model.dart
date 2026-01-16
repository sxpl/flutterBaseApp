import 'package:my_app/pages/user/user_pipeline.dart';
import 'package:my_app/utils/app_log.dart';

import '../../http/api.dart';
import '../../http/api_service.dart';
import '../../model/resp_login.dart';

class UserViewModel {
  Future<RespLogin> loginWithEmail(String email, String password) async {
    Map<String, dynamic> params = {'account_source': 3, 'email': email, 'token': password};
    var response = await ApiService.instance.request<RespLogin>(Api.pathLogin, params: params).post();
    AppLog.d("UserViewModel.loginWithEmail()--${response.response}");
    if (response.isOk()) {
      RespLogin user = response.t!;
      final token = user.token;
      final userData = user.user;
      if (token != null && userData != null) {
        UserPipeline.instance.setUser(token, userData);
      }
      return Future.value(user);
    } else {
      return Future.error(response);
    }
  }

  // 添加登出方法
  Future<void> logout() async {
    await UserPipeline.instance.clear();
    AppLog.d("User logged out successfully");
  }

  // 检查用户是否已登录
  bool isLoggedIn() {
    final token = UserPipeline.instance.token;
    return token != null && token.isNotEmpty;
  }
}