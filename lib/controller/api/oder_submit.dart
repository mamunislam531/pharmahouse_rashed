import 'dart:convert';
import 'dart:developer';
import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/my_order/order_success.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class OrderSubmitService {
  static Future<OrderSuccess?> service({required Map<String, dynamic> orderData}) async {
    try {
      Uri uri = Uri.parse(Apis.orderSubmitUrl);
      var header = {'Content-Type': 'application/json', 'Accept': 'application/json'};
      var response = await http.post(uri, body: jsonEncode(orderData), headers: header);
      if (response.statusCode == 200) {
        await EasyLoading.showSuccess("Order Submitted Successfully".tr,);
        if (jsonDecode(response.body)['data'] != null) {
          OrderSuccess model = OrderSuccess.fromJson(jsonDecode(response.body)['data']);
          return model;
        }
      }
    } catch (e) {
      log("Error Order Submit : $e");
    }
    await EasyLoading.showError("Order Failed.!! Please try again.".tr, duration: Duration(seconds: 2));
    await Future.delayed(Duration(seconds: 2));
    return null;
  }
}
