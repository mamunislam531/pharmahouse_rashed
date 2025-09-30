import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/model/company.dart';
import 'package:http/http.dart' as http;

class CompanyService {
  static Future<List<CompanyModel>> service() async {
    try {
      var url = Uri.parse(Apis.companyUrl);
      var headers = {
        'Accept': 'application/json',
      };
      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        var decodedData = jsonData["data"];
        if (decodedData != null) {
          if (decodedData is List) {
            
            return decodedData.map((item) => CompanyModel.fromJson(item)).toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        log("Error: Failed to retrieve company. Status code: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      log(e.toString());
    }
    return [];
  }
}
