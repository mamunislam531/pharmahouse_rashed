import 'dart:convert';
import 'dart:developer';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;

import '../../../utils/common_function/common_snackbar_message.dart';
import '../api_urls.dart';

class RegistrationService {
  static Future<String> imageService({required Map<String, String?> image}) async {
    try {
      final url = Uri.parse(Apis.imageUrl);

      var request = http.MultipartRequest("POST", url);
      request.files.add(await http.MultipartFile.fromPath('image', image['image']!));

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();
      log("Response Body: $responseBody");

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(responseBody)['data'];
        if (jsonResponse != null) {
          return jsonResponse['Location'];
        } else {
          log("Error: Location URL not found in response");
        }
      } else {
        log("Image upload failed with status: ${response.statusCode}");
      }
    } catch (e) {
      log("Error : $e");
    }
    return "";
  }

  static Future<bool> service({required Map<String, dynamic> data}) async {
    try {
      final url = Uri.parse(Apis.registrationUrl);
      var headers = {'Accept': 'application/json', 'Content-Type': 'application/json'};

      // Regular POST request without files
      var response = await http.post(
        url,
        headers: headers,
        body: json.encode({
          'user_name': data['user_name'],
          'user_phone': data['user_phone'],
          'user_password': data['user_password'],
          'user_address': data['user_address'],
          'user_shop': data['user_shop'],
          'nid_image': data['nid_image'],
          'nid_image_back': data['nid_image_back'],
          'drug_licence': data['drug_licence'],
          //'device_id': data['device_id'],
        }),
      );

      if (response.statusCode == 200) {
        await EasyLoading.showSuccess("Account Created Successfully");
        await Future.delayed(Duration(seconds: 2));
        return true;
      } else if (response.statusCode == 400) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        String errorMessage = responseData['message'] ?? "Something went wrong!";
        CommonSnackBarMessage.errorMessage(text: "$errorMessage");
        return false;
      } else {
        CommonSnackBarMessage.errorMessage(text: "Wrong User..!!");
        return false;
      }
    } catch (e) {
      log("Error: $e");
      return false;
    }
  }
}
