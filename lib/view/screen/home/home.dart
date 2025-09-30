import 'dart:developer';
import 'dart:io';

import 'package:pharmahouse/controller/ui/common.dart';
import 'package:pharmahouse/controller/ui/home/home.dart';
import 'package:pharmahouse/controller/ui/nav_bar.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/view/screen/home/widgets/banner.dart';
import 'package:pharmahouse/view/screen/home/widgets/categories.dart';
import 'package:pharmahouse/view/screen/home/widgets/company.dart';
import 'package:pharmahouse/view/screen/home/widgets/just_for_you.dart';
import 'package:pharmahouse/view/screen/home/widgets/offer.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_banner_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/global_value.dart' show cartDataCount;

class HomeView extends StatelessWidget {
  HomeView({super.key});
  final HomeController controller = Get.put(HomeController());
  final CommonController commonController = Get.find<CommonController>();

  @override
  Widget build(BuildContext context) {
    commonController.internetCheck();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 110,
        centerTitle: false,
        backgroundColor: Theme.of(context).primaryColor,
        title: Column(
          spacing: 5,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "CLASSIC PHARMA",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                InkWell(
                  onTap: () {
                    BottomNavigationBarController navController = Get.find();
                    navController.changeIndex(0);
                  },
                  child: Badge(
                    backgroundColor: AppColors.errorColor,
                    label: Obx(
                      () => CustomTextWidget(
                        text: "${cartDataCount.value}",
                        fontSize: 10,
                        fontColor: Colors.white,
                      ),
                    ),
                    child: Icon(Icons.shopping_cart, color: Theme.of(context).cardColor),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 40,
              child: Obx(
                () => InkWell(
                  onTap: () {
                    final BottomNavigationBarController controller =
                        Get.find<BottomNavigationBarController>();
                    controller.currentIndex.value = 1;
                  },
                  child: TextField(
                    cursorColor: Theme.of(context).primaryColor,
                    cursorOpacityAnimates: true,
                    controller: controller.searchController,
                    onChanged: (value) {
                      controller.isSearching.value = value.isNotEmpty;
                    },
                    decoration: InputDecoration(
                      hintText: 'Search here'.tr,
                      filled: true,
                      enabled: false,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      prefixIcon: Icon(Icons.search, color: Theme.of(context).primaryColor),
                      suffixIcon:
                          controller.isSearching.value
                              ? IconButton(
                                onPressed: () {
                                  controller.isSearching.value = false;
                                  controller.searchController.text = "";
                                },
                                icon: Icon(Icons.close, color: Theme.of(context).primaryColor),
                              )
                              : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        controller: controller.justForYouScrollController,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(
            () => Column(
              spacing: 4,
              children: [
                controller.isLoading.value
                    ? CustomShimmerBanner()
                    : BannerSlider(controller: controller),
                commonController.categoriesListData.isEmpty
                    ? Container()
                    : HomeCategories(controller: commonController, homeController: controller),
                controller.offerProductListData.isEmpty
                    ? Container()
                    : HomeOfferProduct(controller: controller),
                commonController.companyListData.isEmpty
                    ? Container()
                    : CompanyView(controller: commonController, homeController: controller),
                controller.jusForYouProductListData.isEmpty
                    ? Container()
                    : JustForYouProduct(controller: controller),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
