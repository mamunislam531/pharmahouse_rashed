import 'dart:io';

import 'package:pharmahouse/controller/ui/authentication/registration.dart';
import 'package:pharmahouse/view/screen/authentication/login/update_login.dart';
import 'package:pharmahouse/view/widgets/common_text_field.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_loading_button.dart';

class ShopPersonalInfoView extends StatelessWidget {
  ShopPersonalInfoView({super.key});
  final RegistrationController controller = Get.put(RegistrationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: controller.formKeyShopInfo,
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 30,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                        text: "Registration".tr,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        fontColor: Theme.of(context).textTheme.titleLarge?.color,
                      ),
                      CustomTextWidget(
                        text: "Please registration to your shop".tr,
                        fontWeight: FontWeight.normal,
                        fontColor: Theme.of(context).textTheme.titleMedium?.color?.withAlpha(150),
                      ),
                    ],
                  ),
                ),
                CustomTextField(
                  controller: controller.shopNameController,
                  prefixIcon: Icon(
                    Icons.shopify_outlined,
                    color: Theme.of(context).primaryColor,
                  ),
                  hintText: "Shop Name".tr,
                  isBorder: true,
                  isFilled: true,
                  borderRadius: 30,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "This field cannot be empty".tr;
                    }
                    return null;
                  },
                  keyboardType: TextInputType.name,
                ),
                CustomTextField(
                  controller: controller.addressController,
                  prefixIcon: Icon(
                    Icons.home_work_outlined,
                    color: Theme.of(context).primaryColor,
                  ),
                  hintText: "Address".tr,
                  isBorder: true,
                  isFilled: true,
                  borderRadius: 30,
                  maxLines: 1,
                  textInputAction: TextInputAction.done,
                  suffixIcon: Icon(
                    Icons.location_on_outlined,
                    color: Theme.of(context).primaryColor,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "This field cannot be empty".tr;
                    }
                    return null;
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Obx(() => Checkbox(
                              activeColor: Theme.of(context).primaryColor,
                              value: controller.isDrugChecked.value,
                              onChanged: (value) {
                                controller.isDrugChecked.value = true;
                                controller.isNidChecked.value = false;
                              },
                            )),
                        CustomTextWidget(
                          text: "Drug License".tr,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          fontColor: Theme.of(context).textTheme.titleMedium?.color?.withAlpha(150),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Obx(() => Checkbox(
                              activeColor: Theme.of(context).primaryColor,
                              value: controller.isNidChecked.value,
                              onChanged: (value) {
                                controller.isNidChecked.value = true;
                                controller.isDrugChecked.value = false;
                              },
                            )),
                        CustomTextWidget(
                          text: "NID".tr,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          fontColor: Theme.of(context).textTheme.titleMedium?.color?.withAlpha(150),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Obx(
                  () => controller.isDrugChecked.isTrue
                      ? buildImagePicker(
                          context: context,
                          placeholderText: "Drug License Photo".tr,
                          onTap: () {
                            controller.pickDrugLicenseImage();
                          },
                          imagePath: controller.selectedDrugLicenseImage,
                        )
                      : Column(
                          spacing: 20,
                          children: [
                            buildImagePicker(
                              context: context,
                              placeholderText: "NID Front Part".tr,
                              onTap: () {
                                controller.pickNidFrontImage();
                              },
                              imagePath: controller.selectedNidFrontImage,
                            ),
                            buildImagePicker(
                              context: context,
                              placeholderText: "NID Back Part".tr,
                              onTap: () {
                                controller.pickNidBackImage();
                              },
                              imagePath: controller.selectedNidBackImage,
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 8.0),
                Obx(
                  () => controller.isLoading.isTrue
                      ? CustomLoadingButtonWidget(borderRadius: 30)
                      : CustomButtonWidget(
                          buttonName: "REGISTER".tr,
                          onTap: () {
                            controller.signUpService();
                          },
                          borderRadius: 30,
                          textColor: Theme.of(context).cardTheme.color,
                        ),
                ),
                Row(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextWidget(
                      text: "Already have an account?".tr,
                      fontWeight: FontWeight.normal,
                      fontColor: Theme.of(context).textTheme.titleSmall!.color,
                    ),
                    InkWell(
                      onTap: () {
                        Get.offAll(() => UpdateLogin());
                      },
                      child: CustomTextWidget(
                        text: "LOGIN".tr,
                        fontWeight: FontWeight.bold,
                        fontColor: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildImagePicker({
    required BuildContext context,
    required String placeholderText,
    required Rx<File?> imagePath,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextWidget(
            text: placeholderText,
            fontWeight: FontWeight.normal,
            fontColor: Theme.of(context).textTheme.titleMedium?.color?.withAlpha(150),
          ),
          SizedBox(height: 5),
          SizedBox(
            height: 200,
            width: MediaQuery.of(context).size.width,
            child: Obx(
              () => Card(
                elevation: 0,
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                  borderSide: BorderSide(
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                child: imagePath.value != null
                    ? Image.file(File(imagePath.value!.path))
                    : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_a_photo_outlined, color: Theme.of(context).primaryColor, size: 50),
                            const SizedBox(height: 8),
                            Text(
                              "Select Photo".tr,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Theme.of(context).textTheme.bodyMedium?.color?.withAlpha(150),
                                  ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
