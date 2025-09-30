import 'dart:developer';

import 'package:bottom_sheet/bottom_sheet.dart';
import 'package:pharmahouse/controller/ui/product/all_product.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/view/screen/product/all_product/product_card.dart';
import 'package:pharmahouse/view/widgets/custom_appbar.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/shimmer/custom_categoris_shimmer.dart';
import '../../../widgets/shimmer/custom_product_shimmer.dart';
import 'bottom_sheet_widget.dart';

class AllProductView extends StatelessWidget {
  AllProductView({super.key, this.leading, this.leadingWidth, this.categoryID});
  final AllProductListController controller = Get.put(AllProductListController());
  final Widget? leading;
  final double? leadingWidth;
  final String? categoryID;

  @override
  Widget build(BuildContext context) {
    controller.fetchArgumentsData();

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (!didPop) {
          Get.back();
        }
      },
      child: Scaffold(
        appBar: CustomAppBar(
          leadingWidth: leadingWidth,
          leading: leading,
          controller: controller,
          context: context,
          onChanged: (search) {
            controller.searchTextA.value = search.toString();
            if (search.isNotEmpty) {
              controller.refreshFun(from: "ref");
            }
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                    () => Expanded(
                      child: controller.selectedACateName.isEmpty &&
                              controller.selectedAComName.isEmpty
                          ? CustomTextWidget(
                              text:
                                  "Currently ${controller.productAListData.length} Products Loaded")
                          : Row(
                              spacing: 10,
                              children: [
                                CustomTextWidget(
                                  text: '${controller.selectedACateName.toString().capitalize}',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  fontColor: Theme.of(context).textTheme.titleMedium!.color!,
                                ),
                                CustomTextWidget(
                                  text: controller.selectedAComName.isNotEmpty &&
                                          controller.selectedACateName.isNotEmpty
                                      ? "-->"
                                      : '',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  fontColor: Theme.of(context).textTheme.titleMedium!.color!,
                                ),
                                Expanded(
                                  child: CustomTextWidget(
                                    text: '${controller.selectedAComName.toString().capitalize}',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                    fontColor: Theme.of(context).textTheme.titleMedium!.color!,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      _openFullScreenBottomSheet(context: context);
                    },
                    icon: const Icon(Icons.tune_outlined),
                  ),
                ],
              ),
              Expanded(
                child: Obx(
                  () => controller.isLoading.isTrue
                      ? Center(child: CustomProductCardShimmer())
                      : controller.productAListData.isEmpty
                          ? Center(
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/no_cart.png",
                                      height: 200,
                                      width: 200,
                                    ),
                                    CustomTextWidget(
                                      text: "Product Not Found.!!".tr,
                                      fontColor: Colors.black54,
                                    ),
                                    SizedBox(height: 100)
                                  ],
                                ),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              // controller: controller.scrollController,
                              itemCount: controller.productAListData.length,
                              itemBuilder: (context, index) {
                                final ProductModel product = controller.productAListData[index];
                                return ProductCard(product: product);
                              },
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openFullScreenBottomSheet({required BuildContext context}) {
    showFlexibleBottomSheet(
      bottomSheetColor: Theme.of(context).cardTheme.color,
      minHeight: 0,
      initHeight: 0.6,
      maxHeight: 0.6,
      context: context,
      isExpand: false,
      builder: (BuildContext context, ScrollController scrollController, double bottomSheetOffset) {
        return Material(
          color: Colors.transparent,
          borderRadius:
              const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
          child: BottomSheetWidget(
            controller: controller,
          ),
        );
      },
    );
  }
}
