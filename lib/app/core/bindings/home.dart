import 'package:get/get.dart';
import '../../../controller/ui/splash.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
