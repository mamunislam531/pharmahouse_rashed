import 'package:pharmahouse/controller/ui/authentication/forgot_password.dart';
import 'package:pharmahouse/view/screen/authentication/login/update_login.dart';
import 'package:pharmahouse/view/widgets/common_text_field.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewPasswordSetView extends StatelessWidget {
  NewPasswordSetView({super.key});
  final ForgotPasswordController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Theme.of(context).textTheme.titleMedium!.color!),
        backgroundColor: Colors.transparent,
        elevation: 5,
        title: CustomTextWidget(
          text: 'Reset Password'.tr,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: controller.newPasswordViewFormKey,
          child: Column(
            spacing: 16,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              CustomTextWidget(
                text: 'Please enter your phone number and we will send 4 digits code to your phone'.tr,
                textAlign: TextAlign.center,
                maxLine: 2,
                fontSize: 13,
                fontWeight: FontWeight.normal,
              ),
              const SizedBox(height: 8),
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
                      if (controller.newPasswordController.text != controller.confirmPasswordController.text) {
                        return "Passwords do not match".tr;
                      }
                      return null;
                    },
                  )),
              Obx(
                () => controller.isLoading.value == true
                    ? const CustomLoadingButtonWidget()
                    : CustomButtonWidget(
                        textColor: Theme.of(context).cardTheme.color,
                        buttonName: 'Reset Password'.tr,
                        onTap: () async {
                          bool a = await controller.submitNewPassword();
                          if (a) {
                            showPasswordResetSuccessDialog(context);
                          }
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showPasswordResetSuccessDialog(BuildContext context) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                insetPadding: const EdgeInsets.all(8),
                child: Container(
                  width: constraints.maxWidth,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    spacing: 16,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 64,
                        backgroundColor: Theme.of(context).primaryColor.withAlpha(20),
                        child: Icon(
                          Icons.check_circle_outline,
                          color: Theme.of(context).primaryColor,
                          size: 64,
                        ),
                      ),
                      CustomTextWidget(
                        text: 'Password reset success'.tr,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      Column(
                        spacing: 8,
                        children: [
                          CustomTextWidget(
                            maxLine: 2,
                            text: 'You have successfully changed your password.'.tr,
                            fontSize: 13,
                            fontColor: Theme.of(context).textTheme.titleMedium?.color,
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomTextWidget(
                            maxLine: 2,
                            text: 'Use the new password to log in.'.tr,
                            fontSize: 13,
                            fontColor: Theme.of(context).textTheme.titleMedium?.color,
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      CustomButtonWidget(
                        width: MediaQuery.of(context).size.width - 200,
                        textColor: Theme.of(context).cardTheme.color,
                        buttonName: 'Go to login'.tr,
                        onTap: () {
                          Get.offAll(() => UpdateLogin());
                        },
                      )
                    ],
                  ),
                ),
              );
            },
          );
        });
  }
}
