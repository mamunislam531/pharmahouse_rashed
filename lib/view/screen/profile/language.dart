import 'package:pharmahouse/controller/ui/profile/language.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageView extends StatelessWidget {
  LanguageView({super.key});

  final LanguageController controller = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: CustomTextWidget(
          text: 'Language'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 20,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: controller.languagesName.length,
          itemBuilder: (context, index) {
            return Card(
              child: Obx(() => ListTile(
                    title: CustomTextWidget(
                      text: controller.languagesName[index],
                    ),
                    trailing: Radio<String>(
                      fillColor: MaterialStateProperty.all(Theme.of(context).primaryColor),
                      value: controller.languages[index],
                      groupValue: controller.selectedLanguage.value,
                      onChanged: (value) {
                        if (value != null) {
                          controller.changeLanguage(value);
                        }
                      },
                    ),
                    onTap: () =>
                        controller.changeLanguage(controller.languages[index]),
                  )),
            );
          },
        ),
      ),
    );
  }
}


