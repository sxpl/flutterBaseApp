import 'package:flutter/material.dart';
import 'package:my_app/generated/l10n.dart';
import 'package:my_app/res/resources.dart';

/// 发现页
class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Resources.background,
      appBar: AppBar(
        title: Text(S.of(context).s_discover),
        centerTitle: true,
        backgroundColor: Resources.colorPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.explore_rounded,
              size: 80,
              color: Resources.colorPrimary.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              S.of(context).s_discover_content,
              style: const TextStyle(fontSize: 20, color: Resources.textNormal),
            ),
          ],
        ),
      ),
    );
  }
}
