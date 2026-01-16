
import 'package:intl/intl.dart';
import 'package:my_app/utils/app_log.dart';


class StrUtils {
  static bool isNullOrEmpty(String? s) {
    return s == null || s.isEmpty;
  }

  static bool isMp4(String url) {
    if (isNullOrEmpty(url)) {
      return false;
    }
    if (url.endsWith('.mp4') || url.endsWith(".MP4")) {
      return true;
    }
    Uri uri = Uri.parse(url);
    String path = uri.path;
    if (path.endsWith('.mp4') || path.endsWith(".MP4")) {
      return true;
    }
    return false;
  }

  static String formatNum(num? a) {
    if (a == null) {
      return "0";
    }
    return NumberFormat.decimalPattern("en_US").format(a);
  }

  static String formatFollowersCntEtc(int cnt) {
    try {
      if (cnt < 1000) {
        return "$cnt";
      } else if (cnt < 1000000) {
        return "${(cnt / 1000).toStringAsFixed(1)}K";
      } else if (cnt < 1000000000) {
        return "${(cnt / 1000000).toStringAsFixed(1)}M";
      } else if (cnt < 1000000000) {
        return "${(cnt / 1000000000).toStringAsFixed(1)}B";
      } else {
        return "${(cnt / 1000000000000).toStringAsFixed(1)}T";
      }
    } catch (e) {
      AppLog.d('error ${e.toString()}');
      return cnt.toString();
    }
  }

  static String formatNumDisplayBriefly(String numString) {
    var format = NumberFormat.compact(); // 使用compact()方法进行格式化
    return format.format(num.parse(numString));
  }

  static double removeTrailingZeros(String n) {
    if (n.contains('.')) {
      return double.parse(
        n.replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), ""), //remove all trailing 0's and extra decimals at end if any
      );
    } else {
      return double.parse(n);
    }
  }
}
