import 'package:cached_network_image/cached_network_image.dart';
import 'package:pharmahouse/controller/ui/profile/profile.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:pharmahouse/view/screen/authentication/change_password.dart';
import 'package:pharmahouse/view/screen/authentication/login/update_login.dart';
import 'package:pharmahouse/view/screen/profile/language.dart';
import 'package:pharmahouse/view/screen/profile/profile_edit.dart';
import 'package:pharmahouse/view/screen/profile/setting/setting.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/ui/profile/setting.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});
  final ProfileController controller = Get.put(ProfileController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Obx(() => ProfileWidget(
                  imageUrl: controller.profileData.value?["user_image"] ?? "",
                  name: controller.profileData.value?["user_name"] ?? "",
                )),
            const SizedBox(height: 10),
            Obx(() => controller.profileData.value?["user_name"] == null
                ? CustomTextWidget(text: "")
                : CustomTextWidget(
                    text: controller.profileData.value?["user_name"] ?? "",
                    fontWeight: FontWeight.bold,
                  )),
            Obx(() => controller.profileData.value?["user_phone"] == null
                ? CustomTextWidget(text: "")
                : CustomTextWidget(
                    text: controller.profileData.value?["user_phone"] ?? "",
                    fontWeight: FontWeight.bold,
                  )),
            const SizedBox(height: 20),
            ProfileMenu(
                context: context,
                title: "Edit Profile".tr,
                icon: Icons.security,
                isIconVisible: true,
                press: () {
                  Get.to(() => ProfileEditView());
                }),
            ProfileMenu(
                context: context,
                title: "Change Password".tr,
                icon: Icons.security,
                isIconVisible: true,
                press: () {
                  Get.to(() => ChangePasswordView());
                }),
            ProfileMenu(
                context: context,
                title: "Language".tr,
                icon: Icons.language,
                isIconVisible: true,
                press: () {
                  Get.to(() => LanguageView());
                }),
            ProfileMenu(
                context: context,
                title: "Setting".tr,
                icon: Icons.settings,
                isIconVisible: true,
                press: () {
                  Get.put(SettingController());

                  Get.to(() => SettingView());
                }),
            ProfileMenu(
                context: context,
                title: "Log Out".tr,
                icon: Icons.logout,
                isIconVisible: false,
                press: () {
                  showLogOutDialog(context);
                }),
          ],
        ),
      ),
    );
  }

  void showLogOutDialog(BuildContext context) {
    showDialog(
        context: context,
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
                        backgroundColor: Theme.of(context).primaryColor.withAlpha(20),
                        child: Icon(
                          Icons.logout,
                          color: Theme.of(context).primaryColor,
                          size: 44,
                        ),
                      ),
                      CustomTextWidget(
                        text: 'Log Out'.tr,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      Column(
                        spacing: 8,
                        children: [
                          CustomTextWidget(
                            maxLine: 2,
                            text: 'Are you sure you want to log out?'.tr,
                            fontSize: 13,
                            fontColor: Theme.of(context).textTheme.titleMedium?.color,
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w500,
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
                                text: "No".tr,
                                fontSize: 13,
                              )),
                          TextButton(
                              onPressed: () async {
                                await LocalData().deleteData(key: "token");
                                Get.offAll(() => UpdateLogin());
                              },
                              child: CustomTextWidget(
                                text: "Yes".tr,
                                fontSize: 13,
                                fontColor: Theme.of(context).primaryColor,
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

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({
    super.key,
    required this.context,
    required this.title,
    required this.isIconVisible,
    required this.press,
    required this.icon,
  });

  final BuildContext context;
  final String title;
  final bool isIconVisible;
  final VoidCallback press;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      child: Card(
        child: TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          ),
          onPressed: press,
          child: Row(
            children: [
              Icon(
                icon,
                color: Theme.of(context).textTheme.titleMedium!.color,
              ),
              SizedBox(width: 8),
              Expanded(
                child: CustomTextWidget(
                  text: title,
                  fontWeight: FontWeight.w500,
                  fontColor: Theme.of(context).textTheme.titleMedium!.color,
                ),
              ),
              isIconVisible
                  ? Icon(
                      Icons.arrow_forward_ios,
                      color: Theme.of(context).textTheme.titleMedium!.color,
                    )
                  : Container(),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileWidget extends StatelessWidget {
  final String? name;
  final String? imageUrl;

  ProfileWidget({this.name, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).primaryColor,
          width: 3.0,
        ),
      ),
      child: CircleAvatar(
        radius: 60.0,
        backgroundColor: Theme.of(context).primaryColor,
        backgroundImage: imageUrl != null && imageUrl!.isNotEmpty ? CachedNetworkImageProvider(imageUrl!) : null,
        child: imageUrl == null || imageUrl!.isEmpty
            ? Text(
                name != null && name!.length >= 2 ? '${name![0]}${name![1]}' : '',
                style: TextStyle(fontSize: 24, color: Colors.white),
              )
            : null,
      ),
    );
  }
}
