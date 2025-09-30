import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class PasswordChangeService {
  static Future<bool> service({required String phone, required String password, required String oldPassword}) async {
    try {
      var url = Uri.parse(Apis.loginUrl);

      var body = jsonEncode({
        "user_phone": phone,
        "user_password": password,
        "previous_password": oldPassword,
      });

      var headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      var response = await http.patch(url, body: body, headers: headers);

      var decodedData = jsonDecode(response.body);
      log("${decodedData['message']}");

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 400) {
        Map<String, dynamic> errors = decodedData ?? {};

        if (errors.containsKey("message")) {
          CommonSnackBarMessage.errorMessage(text: errors["message"]);
          return false;
        }
      } else {
        CommonSnackBarMessage.errorMessage(text: "Password Change Failed.".tr);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error: $e");
      log("Stack Trace: $stackTrace");
    }

    CommonSnackBarMessage.errorMessage(text: "PC: Something went wrong.");
    return false;
  }
}
