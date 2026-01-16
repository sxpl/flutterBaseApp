import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../res/resources.dart';

/// 一个简单的浏览器页面，可加载网页 URL 并可选配工具栏。
class BrowserPage extends StatefulWidget {
  final String url;
  final String title;

  const BrowserPage({required this.url, required this.title, super.key});

  @override
  State<BrowserPage> createState() => _BrowserPageState();
}

class _BrowserPageState extends State<BrowserPage> {
  String _url = "";
  bool _loading = true;
  bool _showToolbar = true;
  late WebViewController _controller;

  @override
  void initState() {
    super.initState();
    if (widget.url.contains("?")) {
      var uri = Uri.parse(widget.url, widget.url.indexOf("?"));
      uri.queryParameters.forEach((k, v) {
        if (k == "need_bar") {
          _showToolbar = boolFromJson(int.tryParse(v));
        }
      });
    }
    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setUserAgent(Platform.isIOS ? "iPhone/myApp/flutter" : "Android/myApp/flutter")
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (int progress) {
                if (progress == 100) {
                  _loading = false;
                  setState(() {});
                }
              },
              onPageStarted: (String url) {
                _loading = true;
              },
              onPageFinished: (String url) {},
            ),
          )
          ..addJavaScriptChannel(
            "jsBridge",
            onMessageReceived: (message) {
              try {
                final data = jsonDecode(message.message);
                switch (data["cmd"]) {
                  case "close":
                    Get.back();
                    break;
                  default:
                    break;
                }
              } catch (e) {
                debugPrint(e.toString());
              }
            },
          )
          ..loadRequest(Uri.parse(widget.url));
    loadUrl();
  }

  Future<void> loadUrl() async {
    String appendString = "uid=123&token=3ddf&version=1.0.0";
    if (widget.url.contains("?")) {
      _url = "${widget.url}&$appendString";
    } else {
      _url = "${widget.url}?$appendString";
    }
    debugPrint("url:${widget.url}\nurl:$_url");
    setState(() {});
  }

  void _closePage() {
    //关闭时防止页面残留
    _url = "";
    setState(() {});
    Get.back();
  }

  void _onBackPressed() async {
    bool canGoBack = await _controller.canGoBack();
    debugPrint("BrowserPage.onBackPressed()--canGoBack:$canGoBack");
    if (canGoBack) {
      _controller.goBack();
      return;
    }
    //关闭时防止页面残留
    _closePage();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // 禁用物理返回键和手势返回
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) _onBackPressed();
      },
      child: Scaffold(
        backgroundColor: Resources.white,
        appBar:
            !_showToolbar
                ? null
                : PreferredSize(
                  preferredSize: const Size.fromHeight(kToolbarHeight),
                  child: AppBar(
                    title: Text(widget.title, style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500)),
                    centerTitle: true,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    leading: IconButton(
                      color: Colors.black,
                      icon: const Icon(Icons.arrow_back_ios),
                      onPressed: () {
                        _onBackPressed();
                      },
                    ),
                  ),
                ),
        body: SafeArea(child: Stack(children: [_url.isEmpty ? Container() : WebViewWidget(controller: _controller)])),
      ),
    );
  }
}

bool boolFromJson(dynamic value) {
  if (value == null) return false;
  if (value is bool) return value;
  if (value is num) return value == 1;
  if (value is String) return value == "1";
  return false;
}

bool? boolFromJsonOrNull(dynamic value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is num) return value == 1;
  if (value is String) return value == "1";
  return null;
}
