import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/view/screen/authentication/login/update_login.dart';
import 'package:pharmahouse/view/screen/splash/splash.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../utils/local_storage/local_storage.dart';

class ProfileService {
  static Future<Map<String, dynamic>?> service() async {
    try {
      var url = Uri.parse(Apis.profileUrl);

      final token = await LocalData().readData(key: "token");

      var headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var decodedData = json.decode(response.body)["data"];
        if (decodedData['user_status'] == "in-active") {
          CommonSnackBarMessage.errorMessage(
              title: "Account Deactivated!!",
              text: "Your account has been disabled by the admin. Please contact the admin.");
          await LocalData().deleteAllData();
          Get.offAll(() => UpdateLogin());
        }
        await LocalData().writeData(key: "user", value: jsonEncode(decodedData));

        return decodedData;
      } else {
        log("Error: Failed to retrieve profile Status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      log('Error fetching data====: $e');
      return null;
    }
  }
}
