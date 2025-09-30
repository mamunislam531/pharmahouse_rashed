import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../model/setting.dart';
import '../../../utils/common_function/common_snackbar_message.dart';

class SettingService {
  static Future<SettingModel?> service() async {
    try {
      var url = Uri.parse(Apis.settingUrl);

      var headers = {
        'Accept': 'application/json',
      };

      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        var decodedData = json.decode(response.body)["data"];
        if (decodedData != null) {
          if (decodedData is List) {
            return SettingModel.fromJson(decodedData.first);
          }
        } else {
          return null;
        }

        return null;
      } else {
        log("Error: Failed to retrieve setting Status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      log('Error fetching data====: $e');
      return null;
    }
  }

  static Future<bool> deleteService({required String id, required String phone}) async {
    try {
      final url = Uri.parse(Apis.profileUrl);
      var headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      var response = await http.patch(url,
          headers: headers,
          body: json.encode({
            '_id': id,
            'user_phone': phone,
            'user_status': "in-active",
          }));

      if (response.statusCode == 200) {
        CommonSnackBarMessage.successMessage(text: "Account Deleted Successfully".tr);
        return true;
      } else {
        CommonSnackBarMessage.errorMessage(text: "Something went wrong!".tr);
        return false;
      }
    } catch (e) {
      log("Error: $e");
      return false;
    }
  }
}
