import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/generated/l10n.dart';
import 'package:my_app/res/resources.dart';

import 'main_page_logic.dart';

class MainPage extends GetView<MainPageLogic> {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(index: controller.currentIndex.value, children: controller.pages)),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, -5))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(child: _buildNavItem(0, Icons.home_rounded, Icons.home_outlined, S.of(context).s_home)),
                Expanded(child: _buildNavItem(1, Icons.explore_rounded, Icons.explore_outlined, S.of(context).s_discover)),
                Expanded(child: _buildNavItem(2, Icons.message_rounded, Icons.message_outlined, S.of(context).s_message)),
                Expanded(child: _buildNavItem(3, Icons.person_rounded, Icons.person_outline_rounded, S.of(context).s_mine)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData activeIcon, IconData inactiveIcon, String label) {
    return Obx(() {
      final isSelected = controller.currentIndex.value == index;
      return GestureDetector(
        onTap: () => controller.changePage(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? Resources.colorPrimary.withValues(alpha: 0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(isSelected ? activeIcon : inactiveIcon, color: isSelected ? Resources.colorPrimary : Resources.textHint, size: 20),
              const SizedBox(height: 4),
              Text(label, style: TextStyle(color: isSelected ? Resources.colorPrimary : Resources.textHint, fontWeight: FontWeight.w600, fontSize: 12)),
            ],
          ),
        ),
      );
    });
  }
}
