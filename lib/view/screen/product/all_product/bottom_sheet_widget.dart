import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controller/ui/product/all_product.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key, required this.controller});
  final AllProductListController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: ListView(
        shrinkWrap: true,
        children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 10),
                  CustomTextWidget(
                    text: 'Filter'.tr,
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                  ),
                  InkWell(
                    onTap: () {
                      controller.refreshFun(from: 'ref');
                      Get.back();
                    },
                    child: Icon(
                      Icons.refresh,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomTextWidget(
                        text: 'Company'.tr,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontColor: Theme.of(context).textTheme.titleMedium!.color!,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Obx(
                    () => SizedBox(
                      height: 60,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.commonController.companyListData.length,
                        itemBuilder: (context, index) {
                          final e = controller.commonController.companyListData[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Obx(
                              () {
                                return InkWell(
                                  onTap: () {
                                    controller.selectedAComID.value = e.id ?? "";
                                    controller.selectedAComName.value = e.companyName ?? "";
                                  },
                                  child: Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                          color: controller.selectedAComID.value == e.id
                                              ? Theme.of(context).primaryColor
                                              : Colors.grey.shade400,
                                          width: controller.selectedAComID.value == e.id ? 3 : 1),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Image.network(
                                        e.companyLogo ?? '',
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomTextWidget(
                        text: 'Categories'.tr,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontColor: Theme.of(context).textTheme.titleMedium!.color!,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Obx(
                    () => SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.commonController.categoriesListData.length,
                        itemBuilder: (context, index) {
                          var ca = controller.commonController.categoriesListData[index];
                          return Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: InkWell(
                              onTap: () {
                                controller.selectedACateID.value = ca.id ?? "";
                                controller.selectedACateName.value = ca.categoryName ?? "";
                              },
                              child: Obx(() => Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: controller.selectedACateID.value == ca.id
                                                ? Theme.of(context).primaryColor
                                                : Colors.grey.shade400,
                                            width:
                                                controller.selectedACateID.value == ca.id ? 3 : 1)),
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    alignment: Alignment.center,
                                    child: CustomTextWidget(
                                      text: ca.categoryName ?? "",
                                      fontColor: Colors.black,
                                    ),
                                  )),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              CustomButtonWidget(
                  textColor: Colors.white,
                  buttonName: 'Search'.tr,
                  onTap: () {
                    controller.refreshFun(from: '');
                    Get.back();
                  }),
              SizedBox(height: 10),
            ],
          ),
        ],
      ),
    );
  }
}
