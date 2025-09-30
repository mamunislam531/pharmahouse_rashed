import 'dart:convert';
import 'dart:developer';

import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAddressController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  GlobalKey<FormState> fromKey = Get.put(GlobalKey<FormState>());
  RxMap<String, dynamic> shippingData = <String, dynamic>{}.obs;
  RxBool isLoading = true.obs;
  // RxList<Map<String, dynamic>> divListData = <Map<String, dynamic>>[].obs;
  // RxList<Map<String, dynamic>> disListData = <Map<String, dynamic>>[].obs;
  // RxList<Map<String, dynamic>> thanaListData = <Map<String, dynamic>>[].obs;
  // RxString selectedDivision = "".obs;
  // RxString selectedDivisionID = "".obs;
  // RxString selectedDistrict = "".obs;
  // RxString selectedDistrictID = "".obs;
  // RxString selectedThana = "".obs;
  // RxString selectedThanaID = "".obs;
  // RxBool isDivisionDropdownError = false.obs;
  // RxBool isDistrictDropdownError = false.obs;
  // RxBool isThanaDropdownError = false.obs;

  @override
  void onInit() {
    super.onInit();
    getShippingInfo();
  }

  getShippingInfo() async {
    var data = await LocalData().readData(key: "shipping_info");
    log("==========s${data}===========");
    if (data.isNotEmpty || data != "") {
      log("=======asasa==========");
      shippingData.value = jsonDecode(data);
      nameController.text = shippingData['name'];
      phoneController.text = shippingData['phone'];
      addressController.text = shippingData['address'];
    }
  }
  // getLoading() async {
  //   isLoading.value = true;
  //
  //   getDivision();
  //   isLoading.value = false;
  // }
  //
  // getDivision() async {
  //   divListData.value = await AddressService.divService();
  //   if (divListData.isNotEmpty) {
  //     log("==========${divListData.first}===========");
  //     selectedDivision.value = divListData.first['name'];
  //     selectedDivisionID.value = divListData.first['id'];
  //     getDistrict(selectedDivisionID.value);
  //   }
  // }
  //
  // getDistrict(id) async {
  //   disListData.value = await AddressService.disService(id: id);
  //   if (divListData.isNotEmpty) {
  //     selectedDistrict.value = divListData.first['name'];
  //     selectedDistrictID.value = divListData.first['id'];
  //     getThana(selectedDistrictID.value);
  //   }
  // }
  //
  // getThana(id) async {
  //   thanaListData.value = await AddressService.thanaService(id: id);
  //   if (thanaListData.isNotEmpty) {
  //     if (divListData.isNotEmpty) {
  //       selectedThana.value = divListData.first['name'];
  //       selectedThanaID.value = divListData.first['id'];
  //     }
  //   }
  // }

  //
  // void divDropdownFun({Map<String, dynamic>? value}) {
  //   if (value != null && value.isNotEmpty) {
  //     selectedDivision.value = "${value['name']}";
  //     selectedDivisionID.value = "${value['id']}";
  //     getDistrict(selectedDivisionID.value);
  //     isDivisionDropdownError.value = false;
  //   }
  // }
  //
  // void disDropdownFun({Map<String, dynamic>? value}) {
  //   if (value != null && value.isNotEmpty) {
  //     selectedDistrict.value = "${value['name']}";
  //     selectedDistrictID.value = "${value['id']}";
  //     getThana(selectedDistrictID.value);
  //     isDistrictDropdownError.value = false;
  //   }
  // }
  //
  // void thanaDropdownFun({Map<String, dynamic>? value}) {
  //   if (value != null && value.isNotEmpty) {
  //     selectedThana.value = "${value['name']}";
  //     selectedThanaID.value = "${value['id']}";
  //     isThanaDropdownError.value = false;
  //   }
  // }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    isLoading.value = false;
    super.dispose();
  }
}
