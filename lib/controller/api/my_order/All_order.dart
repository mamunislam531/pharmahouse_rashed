import 'dart:convert';
import 'dart:developer';
import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/my_order/all_order.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:http/http.dart' as http;

class MyAllOrderService {
  static Future<List<MyAllOrderModel>> service({required String orderStatus}) async {
    try {
      Uri uri = Uri.parse(Apis.orderTrackUrl + "${userID.value}&order_status=$orderStatus");
      var header = {'Content-Type': 'application/json', 'Accept': 'application/json'};
      var response = await http.get(uri, headers: header);
      if (response.statusCode == 200) {
        List<MyAllOrderModel> dataList = [];
        var jsonData = jsonDecode(response.body)['data'];
        for (var i in jsonData) {
          MyAllOrderModel model = MyAllOrderModel.fromJson(i);
          dataList.add(model);
        }
        return dataList;
      }
    } catch (e) {
      log("Error Order Submit : $e");
    }
    return [];
  }
}
