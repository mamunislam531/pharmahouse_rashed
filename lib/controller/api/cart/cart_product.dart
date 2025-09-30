import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/model/cart_product.dart';
import 'package:http/http.dart' as http;

import '../../../utils/common_function/common_snackbar_message.dart';
import '../../../utils/local_storage/local_storage.dart';
import '../api_urls.dart';

class CartProductService {
  static Future<List<CartProductListModel>> service({String? arg}) async {
    try {
      var url = Uri.parse(Apis.cartProductUrl);

      var body = jsonEncode({});

      body = await LocalData().readData(key: "cartProduct");
      log("==========${arg}========CP: Cart product data: $body");

      if (arg != null && arg.isNotEmpty) {
        log("===========aaa==${arg}=================");
        body = jsonEncode({
          "cart_items": [
            {"_id": "$arg", "cart_qty": 1}
          ]
        });
      }
      if (body.isEmpty) {
        return [];
      }

      var headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      var response = await http.post(url, body: body, headers: headers);

      var decodedData = jsonDecode(response.body)["data"];

      if (response.statusCode == 200) {
        if (decodedData != null) {
          if (decodedData is List) {
            return decodedData.map((item) => CartProductListModel.fromJson(item)).toList();
          }
        } else {
          return [];
        }
      } else {
        log("Error: Failed to retrieve all Cart product. Status code: ${response.statusCode}");
        return [];
      }
    } catch (e, stackTrace) {
      log("Error: $e");
      log("Stack Trace: $stackTrace");
    }

    // Default error message in case of failure
    CommonSnackBarMessage.errorMessage(text: "CP: Something went wrong.");
    return [];
  }
}
