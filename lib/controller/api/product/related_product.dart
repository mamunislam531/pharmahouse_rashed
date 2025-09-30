import 'dart:convert';
import 'dart:developer';


import 'package:pharmahouse/model/product.dart';

import '../api_urls.dart';
import 'package:http/http.dart' as http;

class RelatedProductService {
  static Future<List<ProductModel>> service(
    String productSlug,
  ) async {
    try {
            Map<String, String> queryParams = {
        'product_slug': productSlug,
       
      };
      var url = Uri.parse(Apis.relatedProductUrl).replace(queryParameters: queryParams);

      var headers = {
        'Accept': 'application/json' ,
                'Content-Type': 'application/json',
      };
      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        var decodedData = jsonData["data"];
        if (decodedData != null) {
          if (decodedData is List) {
            return decodedData.map((item) => ProductModel.fromJson(item)).toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        log("Error: . Status code: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      log(e.toString());
    }
    return [];
  }
}
