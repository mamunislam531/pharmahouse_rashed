import 'package:pharmahouse/controller/ui/authentication/login.dart';
import 'package:pharmahouse/view/screen/authentication/forgot_password/forgot_password/forgot_password.dart';
import 'package:pharmahouse/view/screen/authentication/registration/personal_info.dart';
import 'package:pharmahouse/view/widgets/common_field.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class UpdateLogin extends StatelessWidget {
  UpdateLogin({super.key});
  final LogInController controller = Get.put(LogInController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: controller.formKey,
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50),
                Center(
                  child: Container(
                    width: 250,
                    height: 120,
                    decoration: BoxDecoration(image: DecorationImage(fit: BoxFit.fitWidth, image: AssetImage("assets/PharmaHouse.png"))),
                  ),
                ),
                CommonField(
                  text: 'Login'.tr,
                  textWeight: FontWeight.bold,
                  validatorIcon: true,
                  controller: controller.phoneController,
                  prefixIcon: Icon(
                    Icons.phone,
                    color: Theme.of(context).textTheme.titleSmall!.color,
                  ),
                  hintText: "Phone Number".tr,
                  isFilled: true,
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
                Obx(
                  () => CommonField(
                    text: 'Password'.tr,
                    textWeight: FontWeight.bold,
                    validatorIcon: true,
                    controller: controller.passwordController,
                    prefixIcon: Icon(Icons.lock, color: Theme.of(context).textTheme.titleSmall!.color),
                    hintText: "Password".tr,
                    isFilled: true,
                    maxLines: 1,
                    obscureText: controller.passwordValidator.value,
                    textInputAction: TextInputAction.done,
                    suffixIcon: IconButton(
                      onPressed: () => controller.setPasswordValidator(),
                      icon: Icon(
                        // ignore: unrelated_type_equality_checks
                        controller.passwordValidator == true ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    validatorFunction: (p0) {
                      if (p0!.isEmpty) {
                        return "This field cannot be empty".tr;
                      }
                      return null;
                    },
                  ),
                ),
                Column(
                  children: [
                    Obx(
                      () => controller.isLoading.isTrue
                          ? CustomLoadingButtonWidget()
                          : CustomButtonWidget(
                              buttonName: "LOGIN".tr,
                              onTap: () {
                                FocusScope.of(context).requestFocus(FocusNode());
                                controller.signInService(context: context);
                              },
                              textColor: Theme.of(context).cardTheme.color,
                            ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            Get.to(() => ForgotPasswordSetView());
                          },
                          child: CustomTextWidget(
                            text: "Forgot Password?".tr,
                            fontColor: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextWidget(
                      text: "Don't have account?".tr,
                      fontWeight: FontWeight.bold,
                      fontColor: Colors.blue,
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => RegistrationPersonalInfoView());
                      },
                      child: CustomTextWidget(
                        text: "REGISTER".tr,
                        fontWeight: FontWeight.bold,
                        fontColor: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
