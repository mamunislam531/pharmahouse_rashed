import 'package:pharmahouse/view/screen/profile/setting/cancellation_policy.dart';
import 'package:pharmahouse/view/screen/profile/setting/company_info.dart';
import 'package:pharmahouse/view/screen/profile/setting/delete_account.dart';
import 'package:pharmahouse/view/screen/profile/setting/privacy_policy.dart';
import 'package:pharmahouse/view/screen/profile/setting/refund_policy.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/ui/profile/setting.dart';
import '../profile.dart';

class SettingView extends StatelessWidget {
  SettingView({super.key});
  final SettingController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Setting'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 16,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              ProfileMenu(
                  context: context,
                  title: "Company Information".tr,
                  icon: Icons.info,
                  isIconVisible: true,
                  press: () {
                    Get.to(() => CompanyInfoView());
                  }),
              ProfileMenu(
                  context: context,
                  title: "Privacy Policy".tr,
                  icon: Icons.info,
                  isIconVisible: true,
                  press: () {
                    Get.to(() => PrivacyPolicyView(
                          data: controller.settingData?.privacyPolicy ?? '',
                        ));
                  }),
              ProfileMenu(
                  context: context,
                  title: "Refund Policy".tr,
                  icon: Icons.info,
                  isIconVisible: true,
                  press: () {
                    Get.to(() => RefundPolicyView(
                          data: controller.settingData?.refundPolicy ?? '',
                        ));
                  }),
              ProfileMenu(
                  context: context,
                  title: "Cancellation Policy".tr,
                  icon: Icons.info,
                  isIconVisible: true,
                  press: () {
                    Get.to(() => CancellationPolicyView(
                          data: controller.settingData?.cancellationPolicy ?? '',
                        ));
                  }),
              ProfileMenu(
                  context: context,
                  title: "Delete Account".tr,
                  icon: Icons.delete,
                  isIconVisible: true,
                  press: () {
                    Get.to(() => DeleteAccountView());
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
