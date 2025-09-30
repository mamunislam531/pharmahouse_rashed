import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/product_details.dart';
import 'package:http/http.dart' as http;

class ProductDetailsService {
  static Future<ProductDetailsModel?> service(String productSlug) async {
    try {
      var url = Uri.parse("${Apis.productDetailsUrl}${productSlug}");

      var headers = {
        'Accept': 'application/json',
      };

      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var data = json.decode(response.body)["data"];

        return ProductDetailsModel.fromJson(data);
      } else {
         log("Error: Failed to retrieve product details. Status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      log('Error fetching data====: $e');
      return null;
    }
  }
}
