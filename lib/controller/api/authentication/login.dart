import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LogInService {
  static Future<bool> service({
    required String phone,
    required String password,
    required String deviceID,
    required BuildContext context,
  }) async {
    try {
      var url = Uri.parse(Apis.loginUrl);

      log("==========${deviceID}");
      // var body = jsonEncode({"user_phone": phone, "user_password": password, "device_id": deviceID});
      var body = jsonEncode({"user_phone": phone, "user_password": password});

      var headers = {'Accept': 'application/json', 'Content-Type': 'application/json'};

      // Call Login Api
      var response = await http.post(url, body: body, headers: headers);

      // Decode response Data
      var decodedData = jsonDecode(response.body);

      log("==============${decodedData}");
      if (response.statusCode == 200) {
        await LocalData().writeData(key: "token", value: decodedData['data']['token']);

        CommonSnackBarMessage.successMessage(text: "Logged In Successfully.");
        return true;
      } else if (decodedData['message'] == "Invalid User !") {
        CommonSnackBarMessage.errorMessage(
          title: "Admin Permission Required",
          text: "Please Contact with Admin..!!",
        );
        return false;
      } else if (decodedData['message'] == "Device does not match !") {
        _showDialog(context);
        return false;
      } else {
        CommonSnackBarMessage.errorMessage(text: "Wrong User..!!");
        return false;
      }
    } catch (e) {
      log("Error: $e");
    }

    CommonSnackBarMessage.errorMessage(text: "LG: Something went wrong.");
    return false;
  }

  /// When User try to login another device
  static Future<dynamic> _showDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            title: CustomTextWidget(
              text: "Device Mismatch!!",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              fontColor: Theme.of(context).primaryColor,
            ),
            content: Text(
              "Your account is registered by another phone.\nFor security reasons, Please login from your registered phone.",
            ),
            actions: [
              InkWell(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).primaryColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: CustomTextWidget(
                    text: "Ok",
                    fontSize: 15,
                    fontColor: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
    );
  }
}
