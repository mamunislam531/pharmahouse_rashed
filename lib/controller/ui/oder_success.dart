import 'dart:developer';

import 'package:pharmahouse/model/my_order/order_success.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:get/get.dart';


class OrderSuccessController extends GetxController {
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getArgumentData();
  }

  Rxn<OrderSuccess> orderData = Rxn<OrderSuccess>();
  getArgumentData() async {
    isLoading.value = true;
    var a = await Get.arguments ?? null;
    if (a != null) {
      orderData.value = a;
    }
    isLoading.value = false;
    log("========orderData :  ${orderData.value?.subTotalAmount}=====================");
  }

  clearData() async {
    await LocalData().deleteData(key: "cartProduct");
    
  }
}
