
import 'package:pharmahouse/controller/api/authentication/login.dart';
import 'package:pharmahouse/utils/common_function/device_information.dart';
import 'package:pharmahouse/view/screen/navigation/nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LogInController extends GetxController {
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  RxBool isLoading = false.obs;

  var passwordValidator = true.obs;
  RxBool isPasswordEnable = true.obs;

  setPasswordValidator() {
    passwordValidator.value = !passwordValidator.value;
  }

  var isSwitchToggled = false.obs;
  void switchToggle() {
    isSwitchToggled.value = !isSwitchToggled.value;
  }

  Future signInService({required BuildContext context}) async {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    var devInfo = await DeviceInformation.getDeviceInfo();

    if (devInfo.isEmpty) {
      return;
    }

    isLoading.value = true;
    bool status = await LogInService.service(
      phone: phoneController.text,
      password: passwordController.text,
      deviceID: devInfo,
      context: context,
    );
    isLoading.value = false;
    if (status) {
      await Get.offAll(() => BottomNavigationBarView());
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    isLoading.value = false;
    super.dispose();
  }
}
