import 'package:pharmahouse/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonSnackBarMessage {
  static noInternetConnection() {
    Get.snackbar("You are Offline !!".tr, "Please check internet connection.".tr,
        backgroundColor: Colors.red.shade50,
        colorText: Colors.redAccent,
        snackStyle: SnackStyle.FLOATING,
        duration: const Duration(seconds: 1),
        overlayBlur: 5,
        icon: const Icon(
          Icons.wifi_off_outlined,
          color: Colors.red,
        ),
        snackPosition: SnackPosition.TOP);
  }

  static errorMessage({String? title, required String text}) {
    Get.snackbar(title ?? "Message".tr, text,
        backgroundColor: Colors.red.shade50,
        duration: const Duration(seconds: 2),
        overlayBlur: 3,
        icon: const Icon(
          Icons.error,
          color: Colors.red,
        ),
        colorText: Colors.red,
        snackPosition: SnackPosition.TOP);
  }

  static successMessage({String? title, required String text, IconData? icon, SnackPosition? snackPosition}) {
    Get.snackbar(title ?? "Successful".tr, text,
        icon: Icon(
          icon ?? Icons.verified_user_sharp,
          color: Colors.white,
        ),
        backgroundColor: AppColors.bgLightColor,
        duration: const Duration(seconds: 2),
        colorText: AppColors.appbarLightColor,
        snackPosition: snackPosition ?? SnackPosition.TOP);
  }
}
