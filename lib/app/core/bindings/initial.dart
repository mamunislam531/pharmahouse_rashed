import 'package:get/get.dart';
import '../../../controller/ui/common.dart';
import '../../../controller/ui/splash.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
    Get.lazyPut<CommonController>(() => CommonController());
  }
}
