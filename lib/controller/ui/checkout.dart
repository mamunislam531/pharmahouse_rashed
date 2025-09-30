import 'dart:convert';
import 'dart:developer';
import 'package:pharmahouse/controller/api/cart/cart_product.dart';
import 'package:pharmahouse/controller/api/oder_submit.dart';
import 'package:pharmahouse/controller/api/profile.dart';
import 'package:pharmahouse/model/cart_product.dart';
import 'package:pharmahouse/model/checkout.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:pharmahouse/view/screen/oder_success/oder_success.dart';
import 'package:pharmahouse/view/screen/splash/splash.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CheckoutController extends GetxController {
  var isLoading = false.obs;

  CheckoutModel? checkoutData;
  RxList<CartProductListModel> productData = <CartProductListModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  Future<void> getData() async {
    try {
      String arg = await Get.arguments ?? "";
      isLoading.value = true;
      productData.value = await CartProductService.service(arg: arg);
      calculatePage();
      await getShippingInfo();
    } catch (e) {
      log("Error fetching product details: $e");
    } finally {
      await ProfileService.service();
      isLoading.value = false;
    }
  }

  RxDouble mrpTotal = 0.0.obs;
  RxDouble paymentTotal = 0.0.obs;
  RxDouble shippingCharge = 0.0.obs;

  calculatePage() async {
    mrpTotal.value = 0.00;
    paymentTotal.value = 0.00;
    for (var i in productData) {
      mrpTotal.value += double.parse(i.productPrice.toString()) * int.parse(i.cartQty.toString());
      paymentTotal.value += double.parse(i.productDiscountPrice.toString()) * int.parse(i.cartQty.toString());
    }
  }

  RxMap<String, dynamic> shippingData = <String, dynamic>{}.obs;
  getShippingInfo() async {
    var data = await LocalData().readData(key: "shipping_info");
    if (data.isNotEmpty) {
      shippingData.value = jsonDecode(data);
    }
  }

  checkUserData() async {
    if (shippingData.isEmpty) {
      CommonSnackBarMessage.errorMessage(text: "Please Enter Shipping Address".tr);
      return false;
    }
    if (userID.value == "") {
      CommonSnackBarMessage.errorMessage(text: "You are logged out. Please Login Again".tr);
      Get.offAll(SplashView());
      return false;
    }

    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return false;
    }
    return true;
  }

  orderSubmitFun() async {
    var pList = [];

    for (var i in productData) {
      var jsonData = {
        "product_id": i.sId ?? "",
        "product_quantity": i.cartQty,
        "product_price": i.productDiscountPrice,
        "product_main_price": i.productPrice,
        "product_buying_price": i.productBuyingPrice
      };
      pList.add(jsonData);
    }

    var orderData = {
      "customer_phone": shippingData['phone'],
      "customer_name": shippingData['name'],
      "shipping_location": shippingData['address'],
      "order_status": "pending",
      "pending_time": DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(DateTime.now()).toString() + ".000Z",
      "sub_total_amount": mrpTotal.value,
      "discount_amount": mrpTotal.value - paymentTotal.value,
      "shipping_cost": shippingCharge.value,
      "grand_total_amount": paymentTotal.value + shippingCharge.value,
      "customer_id": userID.value,
      "order_products": pList
    };

    log("===Order Data =====${jsonEncode(orderData)}");
    EasyLoading.show();

    var response = await OrderSubmitService.service(orderData: orderData);
    await EasyLoading.dismiss();
    if (response != null) {
      LocalData().deleteData(key: "cartProduct");

      Get.to(OrderSuccessPage(), arguments: response);
    }
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.value = false;
  }
}
