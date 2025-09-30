import 'dart:developer';

import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:get/get.dart';

class WelcomeController extends GetxController {
  var currentPage = 0.obs;

  void changePage(int index) async {
    if (currentPage.value == 1) {
      log("======== LocalData().deleteAllData() : ${currentPage.value}==============");
      await LocalData().deleteAllData();
    }
    currentPage.value = index;
  }
}
