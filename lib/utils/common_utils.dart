import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:my_app/utils/app_log.dart';

class CommonUtils {
  static Future<bool> isConnectivity() async {
    List<ConnectivityResult> connectivityResult = await Connectivity().checkConnectivity();
    AppLog.d("connectivityResult:$connectivityResult");
    if (connectivityResult.contains(ConnectivityResult.mobile) || connectivityResult.contains(ConnectivityResult.wifi)) {
      return true;
    }
    return false;
  }
}
