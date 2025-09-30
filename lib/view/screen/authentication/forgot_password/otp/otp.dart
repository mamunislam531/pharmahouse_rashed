import 'package:pharmahouse/controller/ui/authentication/forgot_password.dart';
import 'package:pharmahouse/view/screen/authentication/forgot_password/otp/form.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpView extends StatelessWidget {
  OtpView({super.key});

  final ForgotPasswordController controller = Get.find<ForgotPasswordController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(onPressed: controller.goBack, icon: const Icon(Icons.arrow_back)),
        iconTheme: IconThemeData(color: Theme.of(context).textTheme.titleMedium?.color),
        elevation: 5,
        title: CustomTextWidget(
          text: 'OTP'.tr,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 8),
                CustomTextWidget(
                  text: 'We will send a 4-digit code to your phone.'.tr,
                  textAlign: TextAlign.center,
                  maxLine: 2,
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                ),
                const SizedBox(height: 8),
                CustomTextWidget(
                  text: 'Code sent to your phone'.tr,
                  textAlign: TextAlign.center,
                  maxLine: 2,
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                ),
                const SizedBox(height: 16),
                OtpForm(controller: controller),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomTextWidget(
                      text: "Didn't receive a code?".tr,
                      fontWeight: FontWeight.normal,
                      fontColor: Theme.of(context).textTheme.titleSmall?.color,
                    ),
                    Obx(
                      () => TextButton(
                        onPressed: controller.pageTimerSeconds.value > 0
                            ? null
                            : () {
                                controller.resentOtp();
                              },
                        child: controller.pageTimerSeconds.value > 0
                            ? RichText(
                                text: TextSpan(children: [
                                TextSpan(
                                  text: "Resend in".tr,
                                  style: TextStyle(color: Theme.of(context).primaryColor, fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                                TextSpan(
                                  text: " ${controller.pageTimerSeconds.value}s",
                                  style: TextStyle(color: Theme.of(context).primaryColor, fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                              ]))
                            : CustomTextWidget(text: "Resend now".tr),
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
