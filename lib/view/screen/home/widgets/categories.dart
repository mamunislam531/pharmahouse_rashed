import 'package:pharmahouse/controller/ui/common.dart';
import 'package:pharmahouse/controller/ui/home/home.dart';
import 'package:pharmahouse/view/screen/category/category.dart';
import 'package:pharmahouse/view/screen/product/all_product/all_product.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/ui/product/all_product.dart';
import '../../../widgets/shimmer/custom_categoris_shimmer.dart';

class HomeCategories extends StatelessWidget {
  HomeCategories({super.key, required this.controller, required this.homeController});
  final CommonController controller;
  final AllProductListController allProductListController = Get.find();
  final HomeController homeController;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          CustomTextWidget(
            text: 'Categories'.tr,
            fontWeight: FontWeight.w600,
            fontSize: 16,
            fontColor: Theme.of(context).textTheme.titleMedium!.color!,
          ),
          InkWell(
              onTap: () {
                Get.to(() => CategoryView());
              },
              child: CustomTextWidget(
                text: 'View All'.tr,
                fontWeight: FontWeight.normal,
                fontSize: 14,
                fontColor: Theme.of(context).textTheme.titleLarge!.color!,
              ))
        ]),
        SizedBox(height: 10),
        SizedBox(
          height: 105,
          child: Obx(
            () => controller.isLoading.value
                ? CategoryShimmerWidget()
                : ListView.builder(
                    controller: homeController.categoryScrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.categoriesListData.length >= 6
                        ? 6
                        : controller.categoriesListData.length,
                    itemBuilder: (context, index) {
                      final e = controller.categoriesListData[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: InkWell(
                          onTap: () {
                            Get.to(
                              () => AllProductView(
                                categoryID: e.id.toString(),
                                leading: IconButton(
                                    onPressed: () {
                                      // allProductListController.getRestoreData();
                                      // allProductListController.updateCompanyIndex(0);
                                      Get.back();
                                    },
                                    icon: Icon(Icons.arrow_back)),
                                leadingWidth: 35,
                              ),
                            );
                          },
                          child: SizedBox(
                            width: 85,
                            child: Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    width: 85,
                                    height: 80,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: Theme.of(context)
                                              .textTheme
                                              .titleSmall!
                                              .color!
                                              .withAlpha(150),
                                        ),
                                        image: DecorationImage(
                                            fit: BoxFit.fill,
                                            image: NetworkImage(e.categoryLogo ?? ""))),
                                  ),
                                ),
                                CustomTextWidget(
                                  text: e.categoryName ?? "",
                                  textAlign: TextAlign.center,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                  fontColor: Colors.black54,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
