import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/api_urls.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../utils/common_function/common_snackbar_message.dart';

class ProfileEditService {
   static Future<String?> imageService({required Map<String, String?> image}) async {
    try {
      final url = Uri.parse(Apis.imageUrl);
      log("url: $url");

      var request = http.MultipartRequest("POST", url);
      request.files.add(await http.MultipartFile.fromPath('image', image['image']!));

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();
      log("Response Body: $responseBody");

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(responseBody)['data'];
        log("jsonResponse: $jsonResponse");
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
    return null;
  }
  static Future<bool> service({required Map<String, dynamic> data}) async {
    
    try {
      final url = Uri.parse(Apis.profileUrl);
       log("url: $url");
      var headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      var response = await http.patch(url,
          headers: headers,
          body: json.encode({
            '_id': data['_id'],
            'user_name': data['user_name'],
            'user_phone': data['user_phone'],
            'user_address': data['user_address'],
            'user_shop': data['user_shop'],
            'user_image': data['user_image'],
          }));

      if (response.statusCode == 200) {
       
        return true;
      } else if (response.statusCode == 400) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        String errorMessage = responseData['message'] ?? "Something went wrong!".tr;

        CommonSnackBarMessage.errorMessage(text: "$errorMessage");

        return false;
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
