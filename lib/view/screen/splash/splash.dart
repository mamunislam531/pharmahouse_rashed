import 'dart:developer';
import 'dart:io';
import 'package:pharmahouse/controller/ui/splash.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';

class SplashView extends StatelessWidget {
  SplashView({super.key});
  final controller = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    checkForUpdate();

    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/logo.png',
          fit: BoxFit.cover,
        ),
      ),
      bottomNavigationBar: Container(
        height: 50,
        child: Obx(
          () => CustomTextWidget(
            text: "Current Apps Version : ${controller.appVersion}",
            fontColor: Theme.of(context).primaryColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        alignment: AlignmentDirectional.bottomEnd,
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      ),
    );
  }

  void checkForUpdate() async {
    try {
      AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();
      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
        var status = await InAppUpdate.performImmediateUpdate();
        if (status == "USER_DENIED_UPDATE" || status == "IN_APP_UPDATE_FAILED") {
          await EasyLoading.showError("আপনি নতুন ভার্সন আপডেট না করলে অ্যাপে ঢুকতে পারবেন না .",
              duration: Duration(seconds: 5));
          exit(0);
        }
      }
    } catch (e) {
      print("Update error: $e");
    }
  }
}
