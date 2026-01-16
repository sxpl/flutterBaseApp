import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/generated/l10n.dart';
import 'package:my_app/routes/pages.dart';
import '../user/user_pipeline.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.6, curve: Curves.easeOut)));

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.6, curve: Curves.elasticOut)));

    _controller.forward();

    // 2.5秒后检查登录状态并跳转
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        _checkLoginStatusAndNavigate();
      }
    });
  }

  // 检查登录状态并相应导航
  void _checkLoginStatusAndNavigate() {
    // 检查是否已登录
    final token = UserPipeline.instance.token;
    final isLoggedIn = token != null && token.isNotEmpty;

    if (isLoggedIn) {
      // 如果已登录，跳转到主页
      Get.offAllNamed(Pages.main);
    } else {
      // 如果未登录，跳转到登录页
      // 使用 Get.offAndToNamed 而不是 Get.offAllNamed，这样会移除当前页面（Splash）并跳转到登录页
      Get.offAndToNamed(Pages.login);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6B4CE6), Color(0xFF8E60FF), Color(0xFFB895FF)],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // 背景装饰圆圈
            Positioned(
              top: -100,
              right: -100,
              child: Container(width: 300, height: 300, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.1))),
            ),
            Positioned(
              bottom: -150,
              left: -100,
              child: Container(width: 400, height: 400, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.08))),
            ),
            // 主内容
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Logo 容器
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 30, offset: const Offset(0, 15))],
                            ),
                            child: const Center(child: Icon(Icons.rocket_launch_rounded, size: 60, color: Color(0xFF8E60FF))),
                          ),
                          const SizedBox(height: 30),
                          // App 名称
                          const Text(
                            'My App',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 2,
                              shadows: [Shadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
                            ),
                          ),
                          const SizedBox(height: 12),
                          // 副标题
                          Text(S.of(context).s_welcome_message, style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.8), letterSpacing: 4)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // 底部加载指示器
            Positioned(
              bottom: 80,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white70)),
                    ),
                    const SizedBox(height: 16),
                    Text(S.of(context).s_loading, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}