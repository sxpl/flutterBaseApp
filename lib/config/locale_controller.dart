import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../mmkv/data_store.dart';
import '../mmkv/key_dat_store.dart';

/// 语言控制器，用于管理应用语言设置
class LocaleController extends GetxController {
  static LocaleController get to => Get.find();

  // 支持的语言列表
  static const List<LocaleOption> supportedLocales = [
    LocaleOption(locale: Locale('en'), name: 'English', nativeName: 'English'),
    LocaleOption(locale: Locale('zh', 'CN'), name: '简体中文', nativeName: '简体中文'),
    LocaleOption(locale: Locale('zh', 'TW'), name: '繁體中文', nativeName: '繁體中文'),
  ];

  // 当前语言
  final Rx<Locale> currentLocale = const Locale('en').obs;

  @override
  void onInit() {
    super.onInit();
    _loadLocale();
  }

  /// 加载保存的语言设置
  Future<void> _loadLocale() async {
    String localeString = DataStore.instance.getString(KeyDataStore.localeKey);
    if (localeString.isNotEmpty) {
      final parts = localeString.split('_');
      if (parts.length == 2 && parts[0].isNotEmpty) {
        currentLocale.value = Locale(parts[0], parts[1]);
      } else if (parts[0].isNotEmpty) {
        currentLocale.value = Locale(parts[0]);
      }
    }
    Get.updateLocale(currentLocale.value);
  }

  /// 切换语言
  Future<void> changeLocale(Locale locale) async {
    currentLocale.value = locale;
    Get.updateLocale(locale);
    // 保存语言设置
    final localeString = locale.countryCode != null ? '${locale.languageCode}_${locale.countryCode}' : locale.languageCode;
    DataStore.instance.putString(KeyDataStore.localeKey, localeString);
  }

  /// 获取当前语言选项
  LocaleOption get currentLocaleOption {
    return supportedLocales.firstWhere(
      (option) => option.locale.languageCode == currentLocale.value.languageCode && option.locale.countryCode == currentLocale.value.countryCode,
      orElse: () => supportedLocales.first,
    );
  }
}

/// 语言选项
class LocaleOption {
  final Locale locale;
  final String name;
  final String nativeName;

  const LocaleOption({required this.locale, required this.name, required this.nativeName});
}
