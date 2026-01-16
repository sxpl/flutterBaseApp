import 'package:get/get.dart';

import 'main_page_logic.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainPageLogic());
  }
}