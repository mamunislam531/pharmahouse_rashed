import 'dart:developer';
import 'package:pharmahouse/controller/api/my_order/All_order.dart';
import 'package:pharmahouse/model/my_order/all_order.dart';
import 'package:get/get.dart';
import '../../utils/common_function/common_snackbar_message.dart';
import '../../utils/common_function/internet_connection_checker.dart';

class MyOrderController extends GetxController {
  var isLoading = false.obs;
  RxInt trackingIndex = 1.obs;
  RxList<MyAllOrderModel> allOrderListData = <MyAllOrderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    internetCheck(status: 'pending');
  }

  internetCheck({required String status}) async {
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    getData(status: status);
  }

  Future<void> getData({required String status}) async {
    try {
      isLoading.value = true;
      allOrderListData.value = await MyAllOrderService.service(orderStatus: status);
    } catch (e) {
      log("Error fetching product list: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
