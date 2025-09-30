import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../controller/ui/profile/setting.dart';
import '../../../widgets/custom_text.dart';

class CompanyInfoView extends StatelessWidget {
  CompanyInfoView({super.key});
  final SettingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Company Information'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 20,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 150,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.grey.shade400)),
                    image: DecorationImage(
                      image: NetworkImage(controller.settingData?.logo ?? 'assets/logo.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -30,
                  left: 16,
                  child: Container(
                    height: 100,
                    width: 100,
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Theme.of(context).primaryColor),
                      borderRadius: BorderRadius.circular(100),
                      image: DecorationImage(
                        image: NetworkImage(controller.settingData?.logo ?? 'assets/logo.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
               
              ],
            ),
            SizedBox(height: 30),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: controller.settingData?.title ?? '',
                    fontWeight: FontWeight.bold,
                    fontColor: Theme.of(context).primaryColor,
                    fontSize: 24,
                  ),
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.phone),
                      CustomTextWidget(
                        text: controller.settingData?.contact ?? '',
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.mail),
                      CustomTextWidget(
                        text: controller.settingData?.email ?? '',
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.location_on),
                      Expanded(
                        child: CustomTextWidget(
                          maxLine: 3,
                          text: controller.settingData?.address ?? '',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.stacked_bar_chart_rounded),
                      CustomTextWidget(
                        text: 'Since'.tr,
                        fontWeight: FontWeight.normal,
                      ),
                      CustomTextWidget(
                        text: controller.settingData?.createdAt != null
                            ? DateFormat("dd MMMM yyyy").format(DateTime.parse(controller.settingData!.createdAt!))
                            : '',
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  HtmlWidget(
                    controller.settingData?.aboutUs ?? '',
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
