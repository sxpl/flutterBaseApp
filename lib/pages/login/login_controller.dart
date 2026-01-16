import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../user/user_view_model.dart';
import '../../routes/pages.dart';

class LoginController extends GetxController {
  final _userViewModel = UserViewModel();

  // 响应式变量
  final isLoading = false.obs;
  final obscurePassword = true.obs;

  // 控制器
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // 切换密码显示/隐藏
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  // 处理登录逻辑
  Future<bool> handleLogin() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        '登录失败',
        '请输入邮箱和密码',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
      return false;
    }

    isLoading.value = true;

    try {
      final result = await _userViewModel.loginWithEmail(emailController.text.trim(), passwordController.text);

      if (result.token != null) {
        // 登录成功，跳转到主页
        Get.offAllNamed(Pages.main);
        return true;
      } else {
        Get.snackbar(
          '登录失败',
          '请检查邮箱和密码是否正确',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: Duration(seconds: 3),
        );
        return false;
      }
    } catch (e) {
      Get.snackbar(
        '登录失败',
        '登录过程中出现错误: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
