import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/config/locale_controller.dart';
import 'package:my_app/generated/l10n.dart';
import 'package:my_app/res/resources.dart';

import '../../routes/pages.dart';
import '../../routes/routers.dart';
import '../user/user_pipeline.dart';
import 'package:flutter/services.dart'; // 添加剪贴板功能导入

/// 个人中心页
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  State<StatefulWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfilePage> with TickerProviderStateMixin {
  late AnimationController _breathController;
  late AnimationController _cardController;
  late AnimationController _listController;
  late Animation<double> _breathAnimation;
  late Animation<double> _cardScaleAnimation;
  late Animation<double> _cardSlideAnimation;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // 呼吸光环动画
    _breathController = AnimationController(duration: const Duration(milliseconds: 2000), vsync: this)..repeat(reverse: true);
    _breathAnimation = Tween<double>(begin: 0.3, end: 0.8).animate(CurvedAnimation(parent: _breathController, curve: Curves.easeInOut));

    // 卡片入场动画
    _cardController = AnimationController(duration: const Duration(milliseconds: 800), vsync: this);
    _cardScaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(CurvedAnimation(parent: _cardController, curve: Curves.elasticOut));
    _cardSlideAnimation = Tween<double>(begin: 50, end: 0).animate(CurvedAnimation(parent: _cardController, curve: Curves.easeOutCubic));

    // 列表交错动画
    _listController = AnimationController(duration: const Duration(milliseconds: 1200), vsync: this);

    // 启动动画
    Future.delayed(const Duration(milliseconds: 200), () {
      _cardController.forward();
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      _listController.forward();
    });
  }

  @override
  void dispose() {
    _breathController.dispose();
    _cardController.dispose();
    _listController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 获取当前用户数据
    final currentUser = UserPipeline.instance.user;

    return Scaffold(
      // 延伸到状态栏
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 背景图片
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF6B4CE6), Color(0xFF8E60FF), Color(0xFFB895FF)],
              ),
            ),
          ),

          // 动态渐变覆盖层
          AnimatedBuilder(
            animation: _breathController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.4 + _breathAnimation.value * 0.1),
                      Resources.colorPrimary.withOpacity(0.1 + _breathAnimation.value * 0.05),
                      Colors.black.withOpacity(0.2),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              );
            },
          ),

          // 内容
          CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              // 自定义AppBar区域
              SliverToBoxAdapter(
                child: Container(
                  margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Text(
                    S.of(context).s_mine,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 2))],
                    ),
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 20)),

              // 用户信息区域 - 毛玻璃卡片 + 入场动画
              SliverToBoxAdapter(
                child: AnimatedBuilder(
                  animation: _cardController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _cardSlideAnimation.value),
                      child: Transform.scale(scale: _cardScaleAnimation.value, child: Opacity(opacity: _cardController.value, child: child)),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Colors.white.withOpacity(0.25), Colors.white.withOpacity(0.1)],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                            boxShadow: [BoxShadow(color: Resources.colorPrimary.withOpacity(0.2), blurRadius: 30, offset: const Offset(0, 10))],
                          ),
                          child: Row(
                            children: [
                              // 头像 - 呼吸光环效果
                              AnimatedBuilder(
                                animation: _breathAnimation,
                                builder: (context, child) {
                                  return Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: [BoxShadow(color: Resources.blue.withOpacity(_breathAnimation.value), blurRadius: 20, spreadRadius: 1)],
                                    ),
                                    child: child,
                                  );
                                },
                                child: GestureDetector(
                                  onTap: () {
                                    // 头像点击效果
                                  },
                                  child: Container(
                                    width: 75,
                                    height: 75,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.3),
                                      shape: BoxShape.circle,
                                      image:
                                          currentUser.avatar != null && currentUser.avatar!.isNotEmpty
                                              ? DecorationImage(image: NetworkImage(currentUser.avatar!), fit: BoxFit.cover)
                                              : null,
                                      border: Border.all(color: Colors.white.withOpacity(0.5), width: 3),
                                    ),
                                    child:
                                        currentUser.avatar == null || currentUser.avatar!.isEmpty
                                            ? const Icon(Icons.person_rounded, size: 38, color: Colors.white)
                                            : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),

                              // 用户名和UID
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      currentUser.username ?? S.of(context).s_username,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        shadows: [Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 5)],
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    // UID 标签
                                    GestureDetector(
                                      onTap: () {
                                        if (currentUser.id != null) {
                                          Clipboard.setData(ClipboardData(text: currentUser.id!));
                                          Get.snackbar(
                                            '复制成功',
                                            'UID 已复制到剪贴板',
                                            snackPosition: SnackPosition.BOTTOM,
                                            backgroundColor: Resources.colorPrimary,
                                            colorText: Colors.white,
                                            margin: const EdgeInsets.all(16),
                                            borderRadius: 12,
                                          );
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(color: Colors.white.withOpacity(0.3)),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              'UID: ${currentUser.handle ?? "N/A"}',
                                              style: const TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w500),
                                            ),
                                            const SizedBox(width: 6),
                                            const Icon(Icons.copy_rounded, size: 14, color: Colors.white70),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // 箭头
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                                child: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 24)),

              // 设置列表 - 毛玻璃背景 + 交错动画
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          children: [
                            _buildAnimatedSettingsTile(
                              context,
                              Icons.language_rounded,
                              S.of(context).s_language_settings,
                              () => _showLanguageBottomSheet(context, Get.find<LocaleController>()),
                              0,
                            ),
                            const SizedBox(height: 12),
                            _buildAnimatedSettingsTile(context, Icons.palette_rounded, '主题设置', () {}, 1),
                            const SizedBox(height: 12),
                            _buildAnimatedSettingsTile(context, Icons.notifications_rounded, '通知设置', () {}, 2),
                            const SizedBox(height: 12),
                            _buildAnimatedSettingsTile(context, Icons.security_rounded, '隐私安全', () {
                              Get.toNamed(Pages.browser, arguments: {"url": "https://juejin.cn/post/7563512910044020745", "title": "隐私安全"});
                            }, 3),
                            const SizedBox(height: 12),
                            _buildAnimatedSettingsTile(context, Icons.info_rounded, '关于应用', () {}, 4),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // 底部安全区域
              SliverToBoxAdapter(child: SizedBox(height: MediaQuery.of(context).padding.bottom + 100)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedSettingsTile(BuildContext context, IconData icon, String title, VoidCallback onTap, int index) {
    return AnimatedBuilder(
      animation: _listController,
      builder: (context, child) {
        final delay = index * 0.15;
        final start = delay;
        final end = (delay + 0.4).clamp(0.0, 1.0);
        final progress = ((_listController.value - start) / (end - start)).clamp(0.0, 1.0);
        final curvedValue = Curves.easeOutBack.transform(progress);
        final opacityValue = progress; // 使用线性值确保在 0-1 范围内
        return Transform.translate(offset: Offset(30 * (1 - curvedValue), 0), child: Opacity(opacity: opacityValue, child: child));
      },
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.15)),
            ),
            child: Row(
              children: [
                // 图标容器 - 渐变背景
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Resources.colorPrimary.withOpacity(0.8), Resources.colorPrimary.withOpacity(0.5)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Resources.colorPrimary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                  child: Icon(icon, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white))),
                Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.white.withOpacity(0.5)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context, LocaleController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 顶部指示条
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 20),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
                ),
              ),

              // 标题
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        S.of(context).s_select_language,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Resources.textTheme),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 语言列表
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: LocaleController.supportedLocales.length,
                  itemBuilder: (context, index) {
                    final option = LocaleController.supportedLocales[index];
                    return Obx(() {
                      final isSelected =
                          controller.currentLocale.value.languageCode == option.locale.languageCode &&
                          controller.currentLocale.value.countryCode == option.locale.countryCode;

                      return InkWell(
                        onTap: () {
                          controller.changeLocale(option.locale);
                          Get.back(); // 关闭弹窗
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  option.nativeName,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                    color: isSelected ? Resources.colorPrimary : Resources.textNormal,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                Icon(Icons.check_circle_rounded, color: Resources.colorPrimary, size: 24)
                              else
                                Icon(Icons.radio_button_unchecked_rounded, color: Resources.textHint, size: 24),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
            ],
          ),
        );
      },
    );
  }
}
