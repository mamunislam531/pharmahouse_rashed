import 'dart:developer';
import 'dart:io';

import 'package:pharmahouse/utils/common_function/device_information.dart';
import 'package:pharmahouse/view/screen/authentication/login/update_login.dart';
import 'package:pharmahouse/view/screen/authentication/registration/shop_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../api/authentication/registration.dart';

class RegistrationController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController shopNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  var formKeyPersonalInfo = GlobalKey<FormState>();
  var formKeyShopInfo = GlobalKey<FormState>();

  RxBool isLoading = false.obs;

  var passwordValidator = true.obs;
  RxBool isPasswordEnable = true.obs;

  setPasswordValidator() {
    passwordValidator.value = !passwordValidator.value;
  }

  Future personInfoService() async {
    if (!formKeyPersonalInfo.currentState!.validate()) {
      return false;
    }
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1));
    Get.to(() => ShopPersonalInfoView());
    isLoading.value = false;
  }

  RxBool isDrugChecked = true.obs;
  RxBool isNidChecked = false.obs;

  void selectDrug() {
    isDrugChecked.value = !isDrugChecked.value;
  }

  void selectNid() {
    isNidChecked.value = !isNidChecked.value;
  }

  Future<String> uploadImgOnServer({required String path}) async {
    String uploadedImageUrl = await RegistrationService.imageService(
      image: {'image': path},
    );
    log("Image URL: $uploadedImageUrl");
    if (uploadedImageUrl == "") {
      log("Image upload failed");
      await EasyLoading.dismiss();
      return "";
    }
    return uploadedImageUrl;
  }

  Future signUpService() async {
    if (!formKeyShopInfo.currentState!.validate()) {
      return false;
    }

    var devInfo = await DeviceInformation.getDeviceInfo();
    if (devInfo.isEmpty) {
      return;
    }

    String nidFrontImage = "";
    String nidBackImage = "";
    String drugImage = "";
    isLoading.value = true;
    await EasyLoading.show();
    if (isNidChecked.value == true) {
      nidFrontImage = await uploadImgOnServer(path: selectedNidFrontImage.value!.path);
      nidBackImage = await uploadImgOnServer(path: selectedNidBackImage.value!.path);
    } else {
      drugImage = await uploadImgOnServer(path: selectedDrugLicenseImage.value!.path);
    }

    log("=================================================");
    log("================nidFrontImage  :$nidFrontImage ==================");
    log("================nidBackImage  :$nidBackImage ==================");
    log("================drugImage  :$drugImage ==================");
    log("==================devInfo======$devInfo=========================");

    var registrationSuccess = await RegistrationService.service(
      data: {
        "user_name": nameController.text,
        "user_phone": phoneController.text,
        "user_password": passwordController.text,
        "user_address": addressController.text,
        "user_shop": shopNameController.text,
        "nid_image": isNidChecked.value ? nidFrontImage : "",
        "nid_image_back": isNidChecked.value ? nidBackImage : "",
        "drug_licence": isDrugChecked.value ? drugImage : "",
        "device_id": devInfo,
      },
    );
    isLoading.value = false;
    await EasyLoading.dismiss();
    if (registrationSuccess) {
      clearField();
      Get.offAll(() => UpdateLogin());
    }
  }

  final Rx<File?> selectedNidFrontImage = Rx<File?>(null);
  final Rx<File?> selectedNidBackImage = Rx<File?>(null);
  final Rx<File?> selectedDrugLicenseImage = Rx<File?>(null);

  Future<void> pickImage(Rx<File?> imageVariable) async {
    try {
      final pickedImage = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );

      if (pickedImage != null) {
        imageVariable.value = File(pickedImage.path);
      } else {
        print("No image selected.");
      }
    } catch (e) {
      print("Error picking image: $e");
    }
  }

  // NID image
  Future<void> pickNidFrontImage() async {
    await pickImage(selectedNidFrontImage);
  }

  Future<void> pickNidBackImage() async {
    await pickImage(selectedNidBackImage);
  }

  // Drug License image
  Future<void> pickDrugLicenseImage() async {
    await pickImage(selectedDrugLicenseImage);
  }

  clearField() {
    nameController.clear();
    phoneController.clear();
    passwordController.clear();
    shopNameController.clear();
    addressController.clear();
  }
}
