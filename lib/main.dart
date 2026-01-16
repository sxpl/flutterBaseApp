import 'package:bot_toast/bot_toast.dart';
import 'package:flustars/flustars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_app/res/theme_utils.dart';
import 'package:my_app/routes/routers.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import 'config/appBinding.dart';
import 'config/locale_controller.dart';
import 'generated/l10n.dart';
import 'mmkv/data_store.dart';

/// 程序主入口
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  LogUtil.init(isDebug: true);
  await DataStore.instance.init();
  Get.put(LocaleController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return RefreshConfiguration(
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) {
          final botToastBuilder = BotToastInit();
          return GetMaterialApp(
            title: 'Flutter Demo',
            initialBinding: AppBinding(),
            debugShowCheckedModeBanner: false,
            scrollBehavior: const MaterialScrollBehavior(),
            supportedLocales: S.delegate.supportedLocales,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            onGenerateRoute: Routers.onGenerateRoute,
            theme: ThemeUtils.themeData,
            themeMode: ThemeMode.dark,
            locale: LocaleController.to.currentLocale.value,
            //添加此回调以防止应用跟随系统语言变化
            localeResolutionCallback: (deviceLocale, supportedLocales) {
              // 始终返回应用当前设置的语言，忽略设备语言
              return LocaleController.to.currentLocale.value;
            },
            builder: (context, child) {
              child = botToastBuilder(context, child);
              return MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling), child: child);
            },
          );
        },
      ),
    );
  }
}
