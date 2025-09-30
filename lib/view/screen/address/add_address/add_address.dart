import 'dart:convert';

import 'package:pharmahouse/controller/ui/address/add_address.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:pharmahouse/view/widgets/common_field.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddAddressView extends StatelessWidget {
  AddAddressView({super.key});
  final AddAddressController controller = Get.put(AddAddressController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).cardColor),
          onPressed: () {
            Get.back();
          },
        ),
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Add Shipping Address'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 16,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            spacing: 16,
            children: [
              CommonField(
                controller: controller.nameController,
                prefixIcon: Icon(
                  Icons.person,
                  color: Theme.of(context).primaryColor,
                ),
                hintText: "Full Name".tr,
                text: "Full Name".tr,
                validatorIcon: true,
                validatorFunction: (value) {
                  if (value == null || value.isEmpty) {
                    return "This field cannot be empty".tr;
                  }
                  return null;
                },
                keyboardType: TextInputType.name,
              ),
              CommonField(
                controller: controller.phoneController,
                prefixIcon: Icon(
                  Icons.phone,
                  color: Theme.of(context).primaryColor,
                ),
                hintText: "Phone Number".tr,
                text: "Phone Number".tr,
                validatorIcon: true,
                validatorFunction: (value) {
                  if (value == null || value.isEmpty) {
                    return "This field cannot be empty".tr;
                  }

                  if (value.length != 11) {
                    return "Enter Valid Phone Number".tr;
                  }
                  return null;
                },
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
              // Obx(
              //   () => Container(
              //     child: CustomDropDown(
              //       title: "Select Division",
              //       validatorIcon: true,
              //       context: context,
              //       label: controller.selectedDivision.value == "" ? "Select Division" : controller.selectedDivision.value,
              //       items: controller.divListData,
              //       borderColor: controller.isDivisionDropdownError.isTrue ? Colors.red : null,
              //       onChanged: (value) {
              //         controller.divDropdownFun(value: value);
              //       },
              //     ),
              //   ),
              // ),
              // Obx(() => Container(
              //       child: CustomDropDown(
              //         title: "Select District",
              //         validatorIcon: true,
              //         context: context,
              //         label: controller.selectedDistrict.value == "" ? "Select District" : controller.selectedDistrict.value,
              //         items: controller.disListData,
              //         borderColor: controller.isDistrictDropdownError.isTrue ? Colors.red : null,
              //         onChanged: (value) {
              //           controller.disDropdownFun(value: value);
              //         },
              //       ),
              //     )),
              // Obx(() => Container(
              //       child: CustomDropDown(
              //         title: "Select Thana",
              //         validatorIcon: true,
              //         context: context,
              //         label: controller.selectedThana.value == "" ? "Select Thana" : controller.selectedThana.value,
              //         items: controller.thanaListData,
              //         borderColor: controller.isThanaDropdownError.isTrue ? Colors.red : null,
              //         onChanged: (value) {
              //           controller.thanaDropdownFun(value: value);
              //         },
              //       ),
              //     )),
              CommonField(
                controller: controller.addressController,
                validatorIcon: true,
                text: 'Address'.tr,
                hintText: 'Enter Address'.tr,
                prefixIcon: Icon(
                  Icons.location_pin,
                  color: Theme.of(context).primaryColor,
                ),
                validatorFunction: (value) {
                  if (value == null || value.isEmpty) {
                    return "This field cannot be empty".tr;
                  }
                  return null;
                },
                keyboardType: TextInputType.text,
              ),
              CustomButtonWidget(
                buttonName: "Save".tr,
                onTap: () async {
                  var data = jsonEncode({
                    "name": controller.nameController.text,
                    "phone": controller.phoneController.text,
                    "address": controller.addressController.text
                  });
                  await LocalData().writeData(key: "shipping_info", value: data);
                  Get.back();
                },
                textColor: Theme.of(context).cardTheme.color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
