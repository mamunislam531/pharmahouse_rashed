import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:http/http.dart' as http;

import '../../model/welcome.dart';

class CommonService {
  static Future<List<WelcomeModel>> welcomeService() async {
    try {
      var url = Uri.parse(Apis.welcomeUrl);

      var response = await http.get(
        url,
      );

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        var decodedData = jsonData["data"];
        if (decodedData != null) {
          if (decodedData is List) {
            return decodedData.map((item) => WelcomeModel.fromJson(item)).toList();
          } else {
            return [];
          }
        } else {
          return [];
        }
      } else {
        log("Error: Failed to retrieve welcome. Status code: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      log(e.toString());
    }
    return [];
  }
}
