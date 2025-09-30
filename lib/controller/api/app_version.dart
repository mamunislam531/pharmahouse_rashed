import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/view/screen/authentication/login/update_login.dart';
import 'package:pharmahouse/view/screen/splash/splash.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../utils/local_storage/local_storage.dart';

// This project App version API are not updated this Domain
class AppVersionService {
  static Future<Map<String, dynamic>> service() async {
    try {
      var url = Uri.parse(Apis.appVersion);
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var decodedData = jsonDecode(response.body)['data'][0] ?? {};
        log("==============decodedData : ${decodedData}");
        return decodedData;
      }
    } catch (e) {
      log('Error fetching data====: $e');
    }
    // CommonSnackBarMessage.errorMessage(text: "Failed to load App Version");
    return {};
  }
}
