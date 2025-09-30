import 'package:pharmahouse/controller/ui/authentication/change_password.dart';
import 'package:pharmahouse/view/widgets/common_text_field.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordView extends StatelessWidget {
  ChangePasswordView({super.key});
  final ChangePasswordController controller = Get.put(ChangePasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).cardColor),
          onPressed: () {
            Get.back();
          },
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 5,
        title: CustomTextWidget(
          text: 'Change Password'.tr,
          fontSize: 20,
          fontColor: Theme.of(context).cardColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: controller.formKey,
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Image.asset('assets/images/change_password.png'),
                Obx(() => CustomTextField(
                      controller: controller.oldPasswordController,
                      hintText: "Old Password".tr,
                      labelText: "Old Password".tr,
                      borderRadius: 10,
                      maxLines: 1,
                      obscureText: controller.oldPasswordValidator.value,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        onPressed: () => controller.setOldPasswordValidator(),
                        icon: Icon(
                          // ignore: unrelated_type_equality_checks
                          controller.newPasswordValidator == true ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          // color: Theme.of(context).primaryColor,
                        ),
                      ),
                      validator: (p0) {
                        if (p0!.isEmpty) {
                          return "This field cannot be empty".tr;
                        }
                        return null;
                      },
                    )),
                Obx(() => CustomTextField(
                      controller: controller.newPasswordController,
                      hintText: "New Password".tr,
                      labelText: "New Password".tr,
                      borderRadius: 10,
                      maxLines: 1,
                      obscureText: controller.newPasswordValidator.value,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        onPressed: () => controller.setNewPasswordValidator(),
                        icon: Icon(
                          // ignore: unrelated_type_equality_checks
                          controller.newPasswordValidator == true ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          // color: Theme.of(context).primaryColor,
                        ),
                      ),
                      validator: (p0) {
                        if (p0!.isEmpty) {
                          return "This field cannot be empty".tr;
                        }
                        return null;
                      },
                    )),
                Obx(() => CustomTextField(
                      controller: controller.confirmPasswordController,
                      hintText: "Confirm Password".tr,
                      labelText: "Confirm Password".tr,
                      borderRadius: 10,
                      maxLines: 1,
                      obscureText: controller.confirmPasswordValidator.value,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        onPressed: () => controller.setConfirmPasswordValidator(),
                        icon: Icon(
                          // ignore: unrelated_type_equality_checks
                          controller.confirmPasswordValidator == true ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          // color: Theme.of(context).primaryColor,
                        ),
                      ),
                      validator: (p0) {
                        if (p0!.isEmpty) {
                          return "This field cannot be empty".tr;
                        }
                        if (controller.newPasswordController.text!= controller.confirmPasswordController.text) {
                          return "Passwords do not match".tr;
                        }
                        return null;
                      },
                    )),
                Obx(() =>controller.isLoading.value == true ? CustomLoadingButtonWidget(): CustomButtonWidget(
                      textColor: Theme.of(context).cardTheme.color,
                      buttonName: 'Save'.tr,
                      onTap: () {
                        controller.changePassword();
                      },
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
