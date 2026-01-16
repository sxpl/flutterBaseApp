import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/pages/tabs/profile_page.dart';

import '../tabs/discover_page.dart';
import '../tabs/home_page.dart';
import '../tabs/message_page.dart';

class MainPageLogic extends GetxController {
  final currentIndex = 0.obs;

  final List<Widget> pages = const [
    HomePage(),
    DiscoverPage(),
    MessagePage(),
    ProfilePage(),
  ];

  void changePage(int index) {
    currentIndex.value = index;
  }
}