import 'dart:developer';
import 'package:pharmahouse/controller/api/my_order/my_order_view.dart';
import 'package:pharmahouse/model/my_order/my_order_view.dart';
import 'package:get/get.dart';

import '../../utils/common_function/common_snackbar_message.dart';
import '../../utils/common_function/internet_connection_checker.dart';
import 'my_order.dart';

class MyOrderDetailsController extends GetxController {
  var isLoading = true.obs;
  MyOrderDetailsModel? myOrderData;
  RxList<OrderProducts> myProduct = <OrderProducts>[].obs;
  RxInt trackingIndex = 1.obs;

  @override
  void onInit() {
    super.onInit();
    internetCheck();
    findIndex();
  }

  findIndex() async {
    final MyOrderController controller = Get.find<MyOrderController>();
    trackingIndex.value = controller.trackingIndex.value;
    log("========${trackingIndex.value}================");
  }

  internetCheck() async {
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    getData();
  }

  Future<void> getData() async {
    try {
      Map<String, dynamic> arg = await Get.arguments ?? {};
      if (arg.isEmpty) {
        CommonSnackBarMessage.errorMessage(text: "Order ID not Found, Please Try again.".tr);
        Get.back();
        return;
      }
      isLoading.value = true;
      myOrderData = await MyOrderDetailsService.service(orderID: arg['orderID']);
      myProduct.value = myOrderData?.orderProducts ?? [];
    } catch (e) {
      log("Error fetching product details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void dispose() {
    super.dispose();
    myOrderData = null;
    isLoading.value = false;
  }

  final List<TrackingStep> steps = [
    TrackingStep(title: "Pending".tr, time: "Order received, will hand over to deliveryman soon.".tr),
    TrackingStep(title: "On the Way".tr, time: "Deliveryman is on the way, you’ll receive it soon.".tr),
    TrackingStep(title: "Delivered".tr, time: "Order has been delivered successfully.".tr),
    TrackingStep(title: "Canceled", time: "Your order has been canceled.".tr),
  ];
}

class TrackingStep {
  final String? title;

  final String? time;

  TrackingStep({required this.title, required this.time});
}
