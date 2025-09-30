import 'dart:developer';
import 'dart:io';
import 'package:pharmahouse/controller/api/app_version.dart';
import 'package:pharmahouse/controller/ui/product/all_product.dart';
import 'package:pharmahouse/controller/ui/profile/profile.dart';
import 'package:pharmahouse/utils/common_function/common_function.dart';
import 'package:pharmahouse/view/screen/cart/cart.dart';
import 'package:pharmahouse/view/screen/home/home.dart';
import 'package:pharmahouse/view/screen/my_order/my_order.dart';
import 'package:pharmahouse/view/screen/product/all_product/all_product.dart';
import 'package:pharmahouse/view/screen/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/app_colors.dart';
import '../../view/widgets/custom_text.dart';
import 'cart.dart';
import 'common.dart';
import 'home/home.dart';
import 'my_order.dart';

class BottomNavigationBarController extends GetxController {
  var currentIndex = 2.obs;
  List<Widget> bottomBarPages = [
    CartView(),
    AllProductView(),
    HomeView(),
    MyOrderPage(),
    ProfileView(),
  ];

  void changeIndex(int index) {
    currentIndex.value = index;
    if (currentIndex.value == 0) {
      final CartProductListController controller = Get.find<CartProductListController>();
      controller.getData();
    } else if (currentIndex.value == 1) {
      final AllProductListController controller = Get.find<AllProductListController>();
      controller.productAListData.clear();
      controller.internetCheck();
    } else if (currentIndex.value == 2) {
      final HomeController controller = Get.find<HomeController>();
      final CommonController commonController = Get.find<CommonController>();
      commonController.internetCheck();
      controller.internetCheck();
    } else if (currentIndex.value == 3) {
      final MyOrderController controller = Get.find<MyOrderController>();
      controller.internetCheck(status: "pending");
    } else if (currentIndex.value == 4) {
      final ProfileController controller = Get.find<ProfileController>();
      controller.internetCheck();
    }
  }

  void fetchAppVersion(BuildContext context) async {
    final info = await PackageInfo.fromPlatform();

    var appV = "${info.version}+${info.buildNumber}";
    var data = await AppVersionService.service();
    if (data.isNotEmpty) {
      if (data['app_version'] == appV || data['app_version'] == "0") {
        return;
      } else {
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
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      spacing: 16,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomTextWidget(
                          text: 'নতুন ভার্সন আসছে !!'.tr,
                          fontSize: 20,
                          fontColor: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                        Column(
                          spacing: 8,
                          children: [
                            CustomTextWidget(
                              maxLine: 4,
                              text:
                                  "অ্যাপে নতুন ফিচারস যোগ করা হয়েছে। অ্যাপের সকল আপডেট পেতে এখনই নতুন ভার্সন আপডেট করে নিন।"
                                      .tr,
                              fontSize: 14,
                              fontColor: Theme.of(context).textTheme.titleMedium?.color,
                              textAlign: TextAlign.start,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            TextButton(
                              onPressed: () {
                                exit(0);
                              },
                              child: CustomTextWidget(
                                text: "পরে করবো".tr,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                fontColor: AppColors.errorColor,
                              ),
                            ),
                            TextButton(
                              onPressed: () async {
                                final Uri url = Uri.parse(
                                    'https://play.google.com/store/apps/details?id=com.classicit.pharmahouse');
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                } else {
                                  throw 'Could not launch $url';
                                }
                              },
                              child: CustomTextWidget(
                                text: "আপডেট করুন".tr,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                fontColor: Colors.green,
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
  }

  fetchOrderCount() async {
    CartStorageData.fetchCartData();
  }

  @override
  void onInit() {
    super.onInit();
  }
}
