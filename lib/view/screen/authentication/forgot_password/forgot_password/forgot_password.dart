import 'package:pharmahouse/controller/ui/authentication/forgot_password.dart';
import 'package:pharmahouse/view/widgets/common_text_field.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ForgotPasswordSetView extends StatelessWidget {
  ForgotPasswordSetView({super.key});
  final ForgotPasswordController controller = Get.put(ForgotPasswordController());
 

  @override
  Widget build(BuildContext context) {
    controller.timerCount?.cancel();

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Theme.of(context).textTheme.titleMedium!.color!),
        backgroundColor: Colors.transparent,
        elevation: 5,
        title: CustomTextWidget(
          text: 'Forgot Password'.tr,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: controller.formKey,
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
              CustomTextField(
                controller: controller.phoneController,
                hintText: "Phone Number".tr,
                labelText: "Phone Number".tr,
                borderRadius: 10,
                maxLines: 1,
                textInputAction: TextInputAction.done,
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
              Obx(
                () => controller.isLoading.value
                    ? CustomLoadingButtonWidget()
                    : CustomButtonWidget(
                        textColor: Theme.of(context).cardTheme.color,
                        buttonName: 'Send'.tr,
                        onTap: () {
                          controller.forgetPassword();
                        },
                      ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
