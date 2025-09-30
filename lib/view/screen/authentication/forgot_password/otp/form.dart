
import 'package:pharmahouse/controller/ui/authentication/forgot_password.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OtpForm extends StatelessWidget {
  final ForgotPasswordController controller;

  const OtpForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    controller.otpControllers.forEach((controller) => controller.clear());
    
    controller.startPageTimer();
       
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(4, (index) {
            return SizedBox(
              height: 55,
              width: 50,
              child: TextFormField(
                controller: controller.otpControllers[index],
                focusNode: controller.focusNodes[index],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(1),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (value) {
                  controller.updateOtp(index, value);
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme.of(context).textTheme.titleSmall!.color!.withOpacity(.5),
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                      width: 2,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 24),
        Obx(() => controller.isLoading.isTrue
            ? const CustomLoadingButtonWidget()
            : CustomButtonWidget(
                textColor: Theme.of(context).cardTheme.color,
                buttonName: 'Next'.tr,
                onTap: () {
                  controller.submitOtp();
                },
              )),
      ],
    );
  }
}
