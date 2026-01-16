import 'package:flutter/material.dart';
import 'package:my_app/generated/l10n.dart';
import 'package:my_app/res/resources.dart';

/// 消息页
class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Resources.background,
      appBar: AppBar(
        title: Text(S.of(context).s_message),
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
              Icons.message_rounded,
              size: 80,
              color: Resources.colorPrimary.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              S.of(context).s_message_content,
              style: const TextStyle(fontSize: 20, color: Resources.textNormal),
            ),
          ],
        ),
      ),
    );
  }
}
