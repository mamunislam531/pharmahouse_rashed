import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:http/http.dart' as http;

class AllProductService {
  static Future<List<ProductModel>> service({
    String? categoryId,
    String? companyId,
    String? searchTerm,
    int? page = 1,
    int? limit = 2000,
  }) async {
    try {
      Map<String, String> queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
      };

      if (categoryId != null && categoryId.isNotEmpty) {
        queryParams['category_id'] = categoryId;
      }
      if (companyId != null && companyId.isNotEmpty) {
        queryParams['company_id'] = companyId;
      }
      if (searchTerm != null && searchTerm.isNotEmpty) {
        queryParams['searchTerm'] = searchTerm;
      }

      var url = Uri.parse(Apis.productUrl).replace(queryParameters: queryParams);
      var headers = {'Accept': 'application/json'};
      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        var decodedData = jsonData["data"];
        if (decodedData != null) {
          List<ProductModel> decodeDataList = [];
          for (var i in decodedData) {
            var a = ProductModel.fromJson(i);
            decodeDataList.add(a);
          }
          return decodeDataList;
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
