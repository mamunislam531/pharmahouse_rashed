import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:http/http.dart' as http;

class OfferProductService {
  //  static Future<List<ProductModel>> service() async {
  //   try {
  //     var url = Uri.parse(Apis.offerProductUrl);
  //      var headers = {
  //       'Accept': 'application/json',
  //     };
  //     var response = await http.get(url, headers: headers);

  //     if (response.statusCode == 200) {
  //       var jsonData = jsonDecode(response.body);
  //       var decodedData = jsonData["data"];
  //       if (decodedData != null) {
  //         if (decodedData is List) {
  //           return decodedData.map((item) => ProductModel.fromJson(item)).toList();
  //         } else {
  //           return [];
  //         }
  //       } else {
  //         return [];
  //       }
  //     } else {
  //        log("Error: Failed to retrieve offer product. Status code: ${response.statusCode}");
  //       return [];
  //     }
  //   } catch (e) {
  //     log(e.toString());
  //   }
  //   return [];
  // }

  static Future<List<ProductModel>> service({
    String? searchTerm,
    int? page = 1,
    int? limit = 2000,
  }) async {
    try {
      // Construct query parameters dynamically
      Map<String, String> queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
      };

      if (searchTerm != null && searchTerm.isNotEmpty) {
        queryParams['searchTerm'] = searchTerm;
      }

      var url = Uri.parse(Apis.offerProductUrl).replace(queryParameters: queryParams);
      var headers = {
        'Accept': 'application/json',
      };
      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        var decodedData = jsonData["data"];
        if (decodedData != null) {
          if (decodedData is List) {
            return decodedData.map((item) => ProductModel.fromJson(item)).toList();
          }
        } else {
          return [];
        }
      } else {
        log("Error: Failed to retrieve all product. Status code: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      log('Exception: $e');
    }
    return [];
  }
}
