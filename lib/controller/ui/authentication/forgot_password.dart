import 'dart:async';
import 'dart:developer';

import 'package:pharmahouse/view/screen/authentication/forgot_password/new_password_set/new_password_set.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/common_function/common_snackbar_message.dart';
import '../../../view/screen/authentication/forgot_password/otp/otp.dart';
import '../../api/authentication/forget_password.dart';

class ForgotPasswordController extends GetxController {
  RxBool isLoading = false.obs;

  TextEditingController phoneController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  Future forgetPassword() async {
    if (!formKey.currentState!.validate()) {
      return false;
    }

    isLoading.value = true;

    bool status = await ForgetPasswordService.phoneService(
      phone: phoneController.text,
    );
    isLoading.value = false;
    if (status) {
      Get.to(() => OtpView());
    }
  }

  final List<TextEditingController> otpControllers = List.generate(4, (index) => TextEditingController());
  //OTP View

  var pageTimerSeconds = 30.obs;
  Timer? timerCount;

  void startPageTimer() {
    pageTimerSeconds.value = 30;
    timerCount = Timer.periodic(Duration(seconds: 2), (timer) {
      log("=======${timer.tick}================");
      if (pageTimerSeconds.value > 0) {
        pageTimerSeconds.value--;
       
      } else {
        timerCount?.cancel();
       
      }
    });
  }

  void goBack() {
    timerCount?.cancel(); // Cancel the timer before going back
    Get.back(); // Navigate back to the previous page
  }

  Future resentOtp() async {
    startPageTimer();
    bool status = await ForgetPasswordService.resendOtpService(
      phone: phoneController.text,
    );

    if (status) {
      CommonSnackBarMessage.successMessage(text: "OTP Sent Successfully.".tr);

      getOtp() == "";
    }
  }

  final List<FocusNode> focusNodes = List.generate(4, (index) => FocusNode());
  final RxList<String> otpValues = List.filled(4, '').obs;

  void updateOtp(int index, String value) {
    if (value.isNotEmpty) {
      otpValues[index] = value;

      if (index < 3) {
        focusNodes[index + 1].requestFocus();
      }
    } else {
      if (index > 0) {
        focusNodes[index - 1].requestFocus();
      }
    }
  }

  String getOtp() => otpValues.join();
  bool isOtpComplete() {
    return otpValues.every((field) => field.isNotEmpty);
  }

  void submitOtp() async {
    FocusScope.of(Get.context!).unfocus();

    if (!otpValues.contains("")) {
      Get.to(() => NewPasswordSetView());
    } else {
      CommonSnackBarMessage.errorMessage(
        text: "Please enter all OTP fields".tr,
      );
    }
  }

  ///New Password View
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  var newPasswordViewFormKey = GlobalKey<FormState>();

  var newPasswordValidator = true.obs;
  var confirmPasswordValidator = true.obs;
  RxBool isNewPasswordEnable = true.obs;
  RxBool isConfirmPasswordEnable = true.obs;

  setNewPasswordValidator() {
    newPasswordValidator.value = !newPasswordValidator.value;
  }

  setConfirmPasswordValidator() {
    confirmPasswordValidator.value = !confirmPasswordValidator.value;
  }

  Future<bool> submitNewPassword() async {
    if (!newPasswordViewFormKey.currentState!.validate()) {
      return false;
    }
    isLoading.value = true;

    bool status = await ForgetPasswordService.setNewPasswordService(
      phone: phoneController.text,
      password: newPasswordController.text,
      otp: getOtp(),
    );

    if (status) {
      await CommonSnackBarMessage.successMessage(text: "Password Reset Successful.".tr);

      phoneController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();
      otpValues.clear();
      getOtp() == "";
      isLoading.value = false;
      return true;
    } else {
      isLoading.value = false;
      return false;
    }
  }

  @override
  void onClose() {
    timerCount?.cancel();
    super.onClose();
  }

  @override
  void dispose() {
    super.dispose();
    otpControllers.forEach((controller) => controller.dispose());
    focusNodes.forEach((node) => node.dispose());
    timerCount?.cancel();
    phoneController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
    getOtp() == "";
  }
}
