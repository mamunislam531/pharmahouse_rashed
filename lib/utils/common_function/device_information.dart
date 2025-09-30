import 'package:device_info_plus/device_info_plus.dart';
import 'common_snackbar_message.dart';

class DeviceInformation {
  static Future<String> getDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String deviceData = "${androidInfo.device}-${androidInfo.id}";
    if (deviceData.isEmpty) {
      CommonSnackBarMessage.errorMessage(title: "Unknown Device..!!", text: "Please Uninstall this App and Install Again.");
    }
    return deviceData;
  }
}
