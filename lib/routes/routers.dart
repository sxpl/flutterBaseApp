import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/routes/pages.dart';

import '../pages/main/main_binding.dart';
import '../pages/main/main_page.dart';
import '../pages/splash/splash_page.dart';
import '../pages/login/login_page.dart';
import '../pages/login/login_binding.dart';
import '../pages/webview/browser_page.dart';

/// 路由管理器负责应用的路由导航和参数传递
class Routers {
  // ==================== 路由生成 ====================
  /// 生成路由
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // 引导页
      case Pages.guid:
        return _buildGuidPageRoute(settings);

      // 主页面 - 使用 GetX 模式
      case Pages.main:
        return _buildGetXRoute(settings, () => const MainPage(), MainBinding());

      // 登录页面 - 使用 GetX 模式
      case Pages.login:
        return _buildGetXRoute(settings, () => LoginPage(), LoginBinding());
      // 浏览器页面
      case Pages.browser:
        final arguments = settings.arguments as Map<String, dynamic>?;
        final String url = arguments?['url'];
        final String title = arguments?['title'];
        return _buildRoute(settings, () => BrowserPage(url: url, title: title));

      // 默认页面
      default:
        return _buildRoute(settings, () => SplashPage());
    }
  }

  // ==================== 私有方法 ====================
  /// 构建标准路由
  static MaterialPageRoute<T> _buildRoute<T>(RouteSettings settings, Widget Function() builder) {
    return MaterialPageRoute<T>(builder: (context) => builder(), settings: settings);
  }

  /// 构建 GetX 路由（带 Binding）
  static GetPageRoute<T> _buildGetXRoute<T>(RouteSettings settings, Widget Function() builder, Bindings binding) {
    return GetPageRoute<T>(page: builder, binding: binding, settings: settings);
  }

  /// 构建引导页路由（特殊处理）
  static MaterialPageRoute _buildGuidPageRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => SplashPage(), settings: settings);
  }
}
