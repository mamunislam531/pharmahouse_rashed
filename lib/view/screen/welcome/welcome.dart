
import 'package:pharmahouse/controller/ui/welcome.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:pharmahouse/view/screen/authentication/auth_select.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';

import '../../../controller/ui/common.dart';

class WelcomeView extends StatelessWidget {
  WelcomeView({super.key});
  final WelcomeController controller = Get.put(WelcomeController());
  final PageController pageController = PageController();
  final CommonController commonController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: 550,
                child: PageView(
                  allowImplicitScrolling: true,
                  controller: pageController, // Assign the PageController
                  onPageChanged: controller.changePage,
                  children: [
                    buildPage(
                      image: 'assets/images/welcome1.png',
                      description: commonController.welcomeFast.value,
                    ),
                    buildPage(
                      image: 'assets/images/welcome_2.png',
                      description: commonController.welcomeSecond.value,
                    ),
                    buildPage(
                      image: 'assets/images/welcome_3.png',
                      description: commonController.welcomeThird.value,
                    ),
                  ],
                ),
              ),
              Obx(() => buildPageIndicator(context, controller.currentPage.value)),
              const SizedBox(height: 20),
              Obx(
                () => controller.currentPage.value == 2
                    ? CustomButtonWidget(
                        textColor: Theme.of(context).cardTheme.color,
                        buttonName: 'Get started'.tr,
                        onTap: () async {
                          await LocalData().writeData(key: 'isWelcome', value: 'true');
                          Get.to(() => AuthSelectScreen());
                        },
                      )
                    : Column(
                        children: [
                          CustomButtonWidget(
                            textColor: Theme.of(context).cardTheme.color,
                            buttonName: 'Next'.tr,
                            onTap: () {
                              pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
                            },
                          ),
                          TextButton(
                            onPressed: () async {
                              await LocalData().writeData(key: 'isWelcome', value: 'true');
                              Get.to(() => AuthSelectScreen());
                            },
                            child: CustomTextWidget(
                              text: "Skip".tr,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPage({required String image, required String description}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          image,
          width: 300,
          height: 280,
          fit: BoxFit.fill,
        ),
        const SizedBox(height: 16),
        Center(child: HtmlWidget(description))
      ],
    );
  }

  Widget buildPageIndicator(context, int currentPage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentPage == index ? 16 : 10,
          height: currentPage == index ? 10 : 10,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(8),
            color: currentPage == index ? Theme.of(context).primaryColor : Colors.grey,
          ),
        );
      }),
    );
  }
}
