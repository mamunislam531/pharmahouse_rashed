import 'dart:developer';

import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:get/get.dart';

import '../../../model/setting.dart';
import '../../../view/screen/authentication/login/update_login.dart';
import '../../api/setting/setting.dart';

class SettingController extends GetxController {
  var isLoading = false.obs;
  SettingModel? settingData;

  Future<void> getData() async {
    isLoading.value = true;

    settingData = await SettingService.service();
    log("Setting Data: $settingData");

    isLoading.value = false;
  }

  @override
  void onInit() {
    super.onInit();
    internetCheck();
  }

  internetCheck() async {
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    getData();
  }

  RxBool isDelete = false.obs;

  deleteAccount({required String id, required String phone}) async {
    isLoading.value = true;
    bool status = await SettingService.deleteService(id: id, phone: phone);
    if (status) {
      Get.offAll(() => UpdateLogin());
      isLoading.value = false;
    } else {
      isLoading.value = false;
    }
  }
}
