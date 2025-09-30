import 'dart:convert';
import 'dart:developer';
import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/my_order/my_order_view.dart';
import 'package:http/http.dart' as http;

class MyOrderDetailsService {
  static Future<MyOrderDetailsModel?> service({required String orderID}) async {
    try {
      Uri uri = Uri.parse(Apis.orderDetailsTrackUrl + orderID);
      var header = {'Content-Type': 'application/json', 'Accept': 'application/json'};
      var response = await http.get(uri, headers: header);
      if (response.statusCode == 200) {
        return MyOrderDetailsModel.fromJson(jsonDecode(response.body)['data']);
      }
    } catch (e) {
      log("Error Order Submit : $e");
    }
    return null;
  }
}
