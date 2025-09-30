import 'dart:developer';
import 'package:pharmahouse/app/routes/route_names.dart';
import 'package:pharmahouse/controller/ui/common.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:pharmahouse/view/screen/authentication/auth_select.dart';
import 'package:pharmahouse/view/screen/navigation/nav_bar.dart';
import 'package:pharmahouse/view/screen/welcome/welcome.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SplashController extends GetxController {
  String? _isWelcome;
  String? _isLogin;
  RxString appVersion = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
    fetchAppVersion();
    timer();
  }

  void fetchAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    appVersion.value = '${info.version}+${info.buildNumber}';
  }

  void _initializeData() async {
    _isLogin = await LocalData().readData(key: 'token');
    _isWelcome = await LocalData().readData(key: 'isWelcome');
  }

  void checkToken() async {
    if (_isWelcome == "true") {
      if (_isLogin == null || _isLogin!.isEmpty) {
        CommonController commonController = Get.put(CommonController());
        await commonController.getWelcomeData();
        Get.offAllNamed(RouteName.authSelectRoute);
      } else {
        Get.offAllNamed(RouteName.bottomBarRoute);
      }
    } else {
      CommonController commonController = Get.put(CommonController());
      await commonController.getWelcomeData();
      Get.offAllNamed(RouteName.welcomeViewRoute);
    }
  }

  void timer() {
    Future.delayed(const Duration(seconds: 3)).then((_) {
      checkToken();
    });
  }
}
