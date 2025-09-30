import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/category.dart';
import 'package:http/http.dart' as http;

class CategoryService {
  static Future<List<CategoryModel>> service() async {
    try {
      var url = Uri.parse(Apis.categoryUrl);
      var headers = {
        'Accept': 'application/json',
      };
      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        var decodedData = jsonData["data"];
        if (decodedData != null) {
          if (decodedData is List) {
            return decodedData.map((item) => CategoryModel.fromJson(item)).toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        log("Error: Failed to retrieve categories. Status code: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      log(e.toString());
    }
    return [];
  }
}
