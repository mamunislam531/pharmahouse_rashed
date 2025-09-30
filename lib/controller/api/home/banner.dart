import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:http/http.dart' as http;

class BannerService {
  Future<List<Map<String, dynamic>>> service() async {
    try {
      var url = Uri.parse(Apis.bannerUrl);

      var response = await http.get(url, headers: {'Accept': 'application/json'});

      log("=========== Response Code: ${response.statusCode} ==============");

      if (response.statusCode == 200) {
        var decodedData = jsonDecode(response.body)["data"];

        if (decodedData != null) {
          if (decodedData is List) {
            return List<Map<String, dynamic>>.from(decodedData);
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        log("Error: Failed to retrieve banner. Status code: ${response.statusCode}");
      }
    } catch (e, stackTrace) {
      log("Error: $e");
      log("Stack Trace: $stackTrace");
    }

    return [];
  }
}
