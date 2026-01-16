import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_app/res/resources.dart';

class ThemeUtils {
  /// 初始化主题；统一使用暗色主题
  static void initTheme() {
    updateStatusBar();
  }

  /// 更新状态栏样式（暗色主题）
  static void updateStatusBar() {
    SystemUiOverlayStyle systemUiOverlayStyle = SystemUiOverlayStyle(
      statusBarColor: Resources.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Resources.transparent,
    );
    SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyle);
  }

  //50: 最浅色（用于超浅背景/高亮）
  // 100-200: 浅色系（用于次级元素/悬停状态）
  // 300-400: 常规色系（用于常规按钮/图标）
  // 500: 基准主色（用于重要按钮/关键元素）
  // 600-900: 深色系（用于深色主题/强调文字）
  static MaterialColor seedColor() {
    return MaterialColor(Resources.colorPrimaryValue, <int, Color>{
      50: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.05), Colors.white),
      100: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.16), Colors.white),
      200: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.32), Colors.white),
      300: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.50), Colors.white),
      400: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.70), Colors.white),
      500: Resources.colorPrimary,
      600: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.87), Colors.black),
      700: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.70), Colors.black),
      800: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.50), Colors.black),
      900: Color.alphaBlend(Resources.colorPrimary.withValues(alpha: 0.25), Colors.black),
    });
  }

  static ThemeData themeData = ThemeData(
    brightness: Brightness.light,
    splashColor: Colors.transparent,
    colorScheme: ColorScheme.fromSeed(seedColor: seedColor()),
    // 应用栏主题配置
    appBarTheme: const AppBarTheme(
      backgroundColor: Resources.white, // 应用栏背景色设为白色
      surfaceTintColor: Colors.transparent, // 移除默认的材质表面色调效果
    ),
    // 文本按钮主题配置
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(1, 1), // 按钮最小尺寸 1x1 像素
        padding: EdgeInsets.zero, // 无内边距
        tapTargetSize: MaterialTapTargetSize.shrinkWrap, // 点击区域与内容对齐
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))), // 圆角矩形边框
      ),
    ),
    // 普通按钮主题配置（配置继承自文本按钮）
    buttonTheme: const ButtonThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
      padding: EdgeInsets.zero, // 无内边距
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
    // 图标按钮主题配置
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        minimumSize: const Size(1, 1),
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
      ),
    ),
    // 对话框主题配置
    dialogTheme: const DialogTheme(backgroundColor: Colors.white),
  );
}
