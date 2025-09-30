import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/controller/api/authentication/password_change.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/common_function/common_snackbar_message.dart';
import '../../../utils/local_storage/local_storage.dart';

class ChangePasswordController extends GetxController {
  RxBool isLoading = false.obs;
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  var oldPasswordValidator = true.obs;
  var newPasswordValidator = true.obs;

  var confirmPasswordValidator = true.obs;
  RxBool isNewPasswordEnable = true.obs;
  RxBool isConfirmPasswordEnable = true.obs;
  setOldPasswordValidator() {
    oldPasswordValidator.value = !oldPasswordValidator.value;
  }

  setNewPasswordValidator() {
    newPasswordValidator.value = !newPasswordValidator.value;
  }

  setConfirmPasswordValidator() {
    confirmPasswordValidator.value = !confirmPasswordValidator.value;
  }

  Future changePassword() async {
    if (!formKey.currentState!.validate()) {
      return false;
    }
   

    isLoading.value = true;
    var userData = await LocalData().readData(key: "user");

    Map<String, dynamic> user = jsonDecode(userData);
    log(user['user_phone']);
    bool status = await PasswordChangeService.service(
      phone: user['user_phone'] ?? "",
      password: newPasswordController.text,
      oldPassword: oldPasswordController.text,
    );

    if (status) {
       CommonSnackBarMessage.successMessage(text: "Password Change Successful.".tr);
      Get.back();
      newPasswordController.clear();
      oldPasswordController.clear();
      confirmPasswordController.clear();
      isLoading.value = false;
    } else {
      isLoading.value = false;
    }
  }
}
