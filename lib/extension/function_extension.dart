import 'dart:async';

import 'package:flutter/foundation.dart';

extension FunctionExtension on Function {
  /// 函数防抖
  ///
  /// [func]: 要执行的方法
  /// [timeout]: 要迟延的时长
  VoidCallback debounce({int? timeout}) {
    return FunctionProxy(this, timeout: timeout).debounce;
  }
}

VoidCallback debounce(Function func, {int? timeout}) {
  return FunctionProxy(func, timeout: timeout).debounce;
}

/// 函数节流
///
/// [func]: 要执行的方法
VoidCallback throttle(Future Function() func) {
  bool enable = true;
  return () {
    if (enable == true) {
      enable = false;
      func().then((_) {
        enable = true;
      });
    }
  };
}

Timer? timer;

class FunctionProxy {
  final Function target;

  FunctionProxy(this.target, {int? timeout}) : timeout = timeout ?? 500;

  final int timeout;

  void debounce() {
    if (timer == null) {
      target.call();
      timer = Timer(Duration(milliseconds: timeout), () {
        timer = null;
      });
    }
  }
}
