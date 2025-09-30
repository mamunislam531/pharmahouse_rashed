import 'dart:io';
import 'package:pharmahouse/controller/ui/nav_bar.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomNavigationBarView extends StatelessWidget {
  BottomNavigationBarView({super.key});
  final BottomNavigationBarController controller = Get.put(BottomNavigationBarController());
  @override
  Widget build(BuildContext context) {
    controller.fetchOrderCount();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchAppVersion(context);
    });
    return WillPopScope(
      onWillPop: () async {
        if (controller.currentIndex.value != 2) {
          controller.currentIndex.value = 2;
          return false;
        }
        showExitDialog(context);
        return false;
      },
      child: Scaffold(
        extendBody: true,
        body: Obx(() {
          return IndexedStack(
            index: controller.currentIndex.value,
            children: controller.bottomBarPages,
          );
        }),
        bottomNavigationBar: Obx(
          () => MoltenBottomNavigationBar(
            barColor: Theme.of(context).primaryColor,
            domeCircleColor: Theme.of(context).cardColor,
            selectedIndex: controller.currentIndex.value,
            onTabChange: (index) {
              controller.changeIndex(index);
            },
            tabs: [
              MoltenTab(
                selectedColor: Theme.of(context).primaryColor,
                unselectedColor: Theme.of(context).cardColor,
                icon: controller.currentIndex.value == 0
                    ? const Icon(Icons.shopping_cart)
                    : Center(
                        child: Badge(
                            backgroundColor: AppColors.errorColor,
                            label: Obx(
                              () => CustomTextWidget(
                                text: "${cartDataCount.value}",
                                fontSize: 10,
                                fontColor: Colors.white,
                              ),
                            ),
                            child: const Icon(Icons.shopping_cart)),
                      ),
              ),
              MoltenTab(
                selectedColor: Theme.of(context).primaryColor,
                unselectedColor: Theme.of(context).cardColor,
                icon: const Icon(Icons.shopify_sharp),
              ),
              MoltenTab(
                selectedColor: Theme.of(context).primaryColor,
                unselectedColor: Theme.of(context).cardColor,
                icon: const Icon(Icons.home),
              ),
              MoltenTab(
                selectedColor: Theme.of(context).primaryColor,
                unselectedColor: Theme.of(context).cardColor,
                icon: const Icon(Icons.local_mall_outlined),
              ),
              MoltenTab(
                selectedColor: Theme.of(context).primaryColor,
                unselectedColor: Theme.of(context).cardColor,
                icon: const Icon(Icons.person),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showExitDialog(BuildContext context) {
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomTextWidget(
                      text: 'Exit Confirmation'.tr,
                      fontSize: 20,
                      fontColor: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        CustomTextWidget(
                          maxLine: 2,
                          text: 'Are you sure you want to exit the app?'.tr,
                          fontSize: 14,
                          fontColor: Theme.of(context).textTheme.titleMedium?.color,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        TextButton(
                          onPressed: () {
                            Get.back();
                          },
                          child: CustomTextWidget(
                            text: "Cancel".tr,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            fontColor: Theme.of(context).primaryColor,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            exit(0);
                          },
                          child: CustomTextWidget(
                            text: "Exit".tr,
                            fontSize: 13,
                            fontColor: AppColors.errorColor,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
