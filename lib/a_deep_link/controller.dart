import 'dart:developer';
import 'package:pharmahouse/a_deep_link/product.dart';
import 'package:get/get.dart';

class ADetailsController extends GetxController {
  RxBool isLoading = true.obs;
  Map<String, dynamic> productData = {};

  fetchProduct({required argID}) async {
    log("==0000000000 ADetailsController =====$argID==========");
    isLoading.value = true;
    await Future.delayed(Duration(seconds: 1));
    var data = await AProductList().data;
    if (data.isNotEmpty) {
      for (var d in data) {
        if (d['id'] == '$argID') {
          productData = d;
          break;
        }
      }
    }
    log("======111111111111111= ADetailsController : $productData===========");
    isLoading.value = false;
  }
}
