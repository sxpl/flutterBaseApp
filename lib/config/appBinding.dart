import 'package:get/get.dart';
import 'package:my_app/config/locale_controller.dart';
import 'package:my_app/res/theme_utils.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() async {
    await applyTheme();
  }

  Future<void> applyTheme() async {
    ThemeUtils.initTheme();
  }
}
