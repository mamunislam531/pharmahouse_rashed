import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/ui/profile/profile.dart';
import '../../../../controller/ui/profile/setting.dart';
import '../../../../utils/common_function/common_snackbar_message.dart';

class DeleteAccountView extends StatelessWidget {
  DeleteAccountView({super.key});
  final SettingController controller = Get.put(SettingController());
  final ProfileController profileController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Delete Account'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 20,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: CustomTextWidget(
                text:
                    "Are you sure you want to delete your account? This action is permanent and cannot be undone. All your data, messages, and settings will be erased. To proceed,  confirm deletion. Once deleted, you will lose access to your account, and recovery will not be possible. If you wish to continue, tap 'Delete Account'. If you need help, contact support. Proceed with caution, as this action is irreversible. Your privacy and security matter to us."
                        .tr,
                maxLine: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            Row(
              children: [
                Obx(() => Checkbox(
                      activeColor: Theme.of(context).primaryColor,
                      value: controller.isDelete.value,
                      onChanged: (value) {
                        controller.isDelete.value = value!;
                      },
                    )),
                CustomTextWidget(
                  text: "I agree to the delete account".tr,
                  fontSize: 14,
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: CustomButtonWidget(
                buttonName: "Delete Account".tr,
                onTap: () {
                  if (controller.isDelete.value) {
                    showDeleteDialog(context);
                  } else {
                    CommonSnackBarMessage.errorMessage(text: "Please agree to delete account".tr);
                  }
                },
                buttonColor: Theme.of(context).primaryColor,
                borderSideColor: Theme.of(context).primaryColor,
                textColor: Theme.of(context).textTheme.headlineSmall!.color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showDeleteDialog(BuildContext context) {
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
                  width: constraints.maxWidth - 40,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    spacing: 16,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: AppColors.errorColor.withAlpha(20),
                        child: Icon(
                          Icons.delete,
                          color: AppColors.errorColor,
                          size: 44,
                        ),
                      ),
                      CustomTextWidget(
                        text: 'Delete Account'.tr,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      Column(
                        spacing: 8,
                        children: [
                          CustomTextWidget(
                            maxLine: 2,
                            text: 'Are you sure you want to delete your account?'.tr,
                            fontSize: 13,
                            fontColor: Theme.of(context).textTheme.titleMedium?.color,
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                              onPressed: () {
                                Get.back();
                              },
                              child: CustomTextWidget(
                                text: "Cancel".tr,
                                fontSize: 13,
                              )),
                          TextButton(
                              onPressed: () {
                                Get.back();
                                controller.deleteAccount(
                                    id: profileController.profileData.value?['_id'] ?? '',
                                    phone: profileController.profileData.value?['user_phone'] ?? '');
                              },
                              child: CustomTextWidget(
                                text: "Delete".tr,
                                fontSize: 13,
                                fontColor: AppColors.errorColor,
                              )),
                        ],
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
