import 'dart:developer';
import 'package:pharmahouse/controller/api/cart/cart_product.dart';
import 'package:pharmahouse/model/cart_product.dart';
import 'package:pharmahouse/utils/common_function/common_function.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class CartProductListController extends GetxController {
  RxBool isLoading = true.obs;
  RxBool isSearching = false.obs;
  RxList<CartProductListModel> productListData = <CartProductListModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    for (int i = 0; i < 50; i++) {
      qtyController.add(TextEditingController(text: "1"));
    }
  }

  Future<void> getData() async {
    try {
      if (!await ConnectionChecker.checkConnection()) {
        CommonSnackBarMessage.noInternetConnection();
        return;
      }
      isLoading.value = true;
      productListData.value = await CartProductService.service();

      initialData();
    } catch (e) {
      log("Error fetching product list: $e");
    }
    if (productListData.isEmpty) {
      await Future.delayed(Duration(seconds: 2));
      isLoading.value = false;
    } else {
      isLoading.value = false;
    }
  }

  initialData() {
    if (productListData.isNotEmpty) {
      for (int i = 0; i < productListData.length; i++) {
        qtyController[i].text = "${productListData[i].cartQty}";
      }
    }
  }

  List<TextEditingController> qtyController = <TextEditingController>[];

  incrementDecrementFun({required bool isIncrement, required int index, String? value}) async {
    if (productListData[index].cartQty != null && value == null) {
      if (isIncrement == false) {
        if (productListData[index].cartQty! <= 1) {
          return EasyLoading.showError("Minimum quantity is 1".tr);
        }
      }

      productListData[index].cartQty = isIncrement ? (productListData[index].cartQty ?? 0) + 1 : (productListData[index].cartQty ?? 0) - 1;
      qtyController[index].text = productListData[index].cartQty.toString();
      await CartStorageData.saveCartItem(
          productId: productListData[index].sId ?? "", quantity: productListData[index].cartQty ?? 0, isCartUpdate: true);
    } else {
      productListData[index].cartQty = int.parse(value!);
      await CartStorageData.saveCartItem(productId: productListData[index].sId ?? "", quantity: int.parse(value.toString()), isCartUpdate: true);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
