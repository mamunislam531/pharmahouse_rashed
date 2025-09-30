// ignore_for_file: unnecessary_null_comparison

import 'dart:developer';
import 'dart:ui';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  var isLoading = false.obs;
  var selectedLanguage = 'en'.obs; // Default to English (en)

  final List<String> languagesName = [
    'English',
    'বাংলা',
    'হিন্দি',
  ];

  final List<String> languages = [
    'en', // English
    'bn', // বাংলা
    'hi', // Hind
  ];

  @override
  void onInit() async {
    super.onInit();
    String? storedLanguage = await LocalData().readData(key: "language");

    if (storedLanguage != null && languages.contains(storedLanguage)) {
      selectedLanguage.value = storedLanguage;
      log("Loaded stored language: $selectedLanguage");
    }
  }

  void changeLanguage(String languageCode) async {
    EasyLoading.show(status: 'loading...');
    if (!languages.contains(languageCode)) return;

    selectedLanguage.value = languageCode;
    await LocalData().writeData(key: 'language', value: languageCode);
    Get.updateLocale(Locale(languageCode));
    await CommonSnackBarMessage.successMessage(
        text: "Language Changed Successfully".tr);
    EasyLoading.dismiss();
  }
}
