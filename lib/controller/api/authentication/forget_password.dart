import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ForgetPasswordService {
  static Future<bool> phoneService({required String phone}) async {
    try {
      var url = Uri.parse(Apis.forgetPasswordUrl);

      var body = jsonEncode({"user_phone": phone});

      var headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      var response = await http.post(url, body: body, headers: headers);

      if (response.statusCode == 200) {
        await EasyLoading.showSuccess("OTP sent to your phone.");
        return true;
      } else {
        CommonSnackBarMessage.errorMessage(text: "Phone Number Not Registered.");
        return false;
      }
    } catch (e, stackTrace) {
      log("Error: $e");
      log("Stack Trace: $stackTrace");
    }

    CommonSnackBarMessage.errorMessage(text: "FP: Something went wrong.");
    return false;
  }

  static Future<bool> setNewPasswordService({required String phone, required String otp, required String password}) async {
    try {
      var url = Uri.parse(Apis.setNewPasswordUrl);

      var body = jsonEncode({
        "user_phone": phone,
        "user_otp": otp,
        "user_password": password,
      });

      var headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      var response = await http.post(url, body: body, headers: headers);
log("==========${response.statusCode}=${response.body}================");
      if (response.statusCode == 200) {
        return true;
      } else {
        CommonSnackBarMessage.errorMessage(text: "Password reset failed".tr);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error: $e");
      log("Stack Trace: $stackTrace");
    }

    CommonSnackBarMessage.errorMessage(text: "FP: Something went wrong.");
    return false;
  }

  static Future<bool> resendOtpService({required String phone}) async {
    try {
      var url = Uri.parse(Apis.resentOtpUrl);

      var body = jsonEncode({"user_phone": phone});

      var headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      var response = await http.post(url, body: body, headers: headers);

      if (response.statusCode == 200) {
        return true;
      } else {
        CommonSnackBarMessage.errorMessage(text: "OTP NOt Sent.".tr);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error: $e");
      log("Stack Trace: $stackTrace");
    }

    CommonSnackBarMessage.errorMessage(text: "RSO: Something went wrong.");
    return false;
  }
}
