import 'package:pharmahouse/controller/ui/authentication/registration.dart';
import 'package:pharmahouse/view/widgets/common_text_field.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RegistrationPersonalInfoView extends StatelessWidget {
  RegistrationPersonalInfoView({super.key});
  final RegistrationController controller = Get.put(RegistrationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: controller.formKeyPersonalInfo,
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  "assets/images/login.png",
                  height: 280,
                  width: MediaQuery.of(context).size.width,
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
                        fontColor:
                            Theme.of(context).textTheme.titleLarge?.color,
                      ),
                      CustomTextWidget(
                        text: "Please registration to your information".tr,
                        fontWeight: FontWeight.normal,
                        fontColor: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.color
                            ?.withAlpha(150),
                      ),
                    ],
                  ),
                ),
                CustomTextField(
                  controller: controller.nameController,
                  prefixIcon: Icon(
                    Icons.person,
                    color: Theme.of(context).textTheme.titleSmall!.color,
                  ),
                  hintText: "Full Name".tr,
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
                  controller: controller.phoneController,
                  prefixIcon: Icon(
                    Icons.phone,
                    color: Theme.of(context).textTheme.titleSmall!.color,
                  ),
                  hintText: "Phone Number".tr,
                  isBorder: true,
                  isFilled: true,
                  borderRadius: 30,
                  validator: (value) {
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
                Obx(() => CustomTextField(
                      controller: controller.passwordController,
                      prefixIcon: Icon(Icons.lock,
                          color: Theme.of(context).textTheme.titleSmall!.color),
                      hintText: "Password".tr,
                      isBorder: true,
                      isFilled: true,
                      borderRadius: 30,
                      maxLines: 1,
                      obscureText: controller.passwordValidator.value,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        onPressed: () => controller.setPasswordValidator(),
                        icon: Icon(
                          // ignore: unrelated_type_equality_checks
                          controller.passwordValidator == true
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      validator: (p0) {
                        if (p0!.isEmpty) {
                          return "This field cannot be empty".tr;
                        }
                        return null;
                      },
                    )),
                const SizedBox(height: 8.0),
                Obx(
                  () => controller.isLoading.value == false
                      ? CustomButtonWidget(
                          buttonName: "Next".tr,
                          onTap: () {
                            controller.personInfoService();
                          },
                          borderRadius: 30,
                          textColor: Theme.of(context).cardTheme.color,
                        )
                      : const CustomLoadingButtonWidget(
                          borderRadius: 30,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
