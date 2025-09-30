import 'dart:ui';

import 'package:pharmahouse/view/screen/authentication/login/update_login.dart';
import 'package:pharmahouse/view/screen/authentication/registration/personal_info.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';

import '../../../controller/ui/common.dart';

class AuthSelectScreen extends StatelessWidget {
  AuthSelectScreen({super.key});
  CommonController commonController = Get.put(CommonController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Stack(
        children: [
          Stack(
            children: [
              // Background Image
              Positioned.fill(child: Image.asset('assets/images/a.png', fit: BoxFit.fill)),
              // Blur Effect
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                  child: Container(color: Colors.transparent),
                ),
              ),

              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      colors: [Colors.black.withOpacity(0.0), Colors.black.withOpacity(.8)],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: 150,
                  width: 150,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(100),
                    image: DecorationImage(fit: BoxFit.cover, image: AssetImage('assets/logo.png')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      HtmlWidget(
                        commonController.authScreen.value,
                        textStyle: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                CustomButtonWidget(
                  textColor: Colors.white,
                  buttonName: "LOGIN".tr,
                  onTap: () {
                    Get.to(UpdateLogin());
                  },
                ),
                CustomButtonWidget(
                  buttonColor: Colors.white,
                  borderSideColor: Colors.white,
                  buttonName: "REGISTER".tr,
                  onTap: () {
                    Get.to(() => RegistrationPersonalInfoView());
                  },
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
