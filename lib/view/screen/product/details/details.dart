import 'package:pharmahouse/controller/ui/product/details.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/common_function/common_function.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/screen/checkout/checkout.dart';
import 'package:pharmahouse/view/screen/product/details/widgets/image_slider.dart';
import 'package:pharmahouse/view/screen/product/details/widgets/related_product.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_offer_shimmer.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_product_details_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';

import '../../../../controller/ui/nav_bar.dart';
import '../../navigation/nav_bar.dart';

class ProductDetailsView extends StatelessWidget {
  ProductDetailsView({super.key});
  final ProductDetailsController controller = Get.put(ProductDetailsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Product Details'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 16,
        ),
        actions: [
          InkWell(
            onTap: () {
              controller.shareProduct();
            },
            child: Icon(Icons.share, color: Theme.of(context).cardColor),
          ),
          SizedBox(width: 20),
          InkWell(
            onTap: () {
              Get.offAll(() => BottomNavigationBarView());
              Future.delayed(Duration(milliseconds: 100), () {
                BottomNavigationBarController navController = Get.find();
                navController.changeIndex(0);
              });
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
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Obx(
          () =>
              controller.isLoading.isTrue
                  ? CustomDetailsShimmer()
                  : controller.productData.value == null
                  ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 300),
                      child: InkWell(
                        onTap: () {
                          controller.getData();
                        },
                        child: Icon(Icons.refresh, color: Theme.of(context).primaryColor, size: 35),
                      ),
                    ),
                  )
                  : Column(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        color: Theme.of(context).textTheme.titleSmall!.color!.withOpacity(.1),
                        child: ImageSlider(controller: controller, sliderViewportFraction: 1),
                      ),
                      Obx(() {
                        if (controller.isLoading.isTrue) {
                          return CustomDetailsShimmer();
                        }
                        var product = controller.productData.value;
                        RxDouble discount = 0.0.obs;
                        if (product?.productDiscountPrice != null) {
                          double pPrice = double.parse(product?.productPrice?.toString() ?? "0");
                          double dPrice = double.parse(
                            product?.productDiscountPrice?.toString() ?? "0",
                          );
                          discount.value = (pPrice - dPrice) / pPrice * 100;
                        }

                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            spacing: 16,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Theme.of(
                                      context,
                                    ).textTheme.titleSmall!.color!.withAlpha(150),
                                  ),
                                ),
                                child: ListTile(
                                  isThreeLine: true,
                                  title: CustomTextWidget(
                                    text:
                                        "${product?.categoryId?.categoryName ?? " "} -${product?.productName ?? " "} - (${product?.productUnit})",
                                    maxLine: 2,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextWidget(
                                        text:
                                            "${product?.companyId?.companyName ?? ""} - ${product?.categoryId?.categoryName ?? ""} ",
                                        fontSize: 12,
                                        maxLine: 2,
                                        fontColor: Theme.of(
                                          context,
                                        ).textTheme.titleMedium!.color?.withAlpha(100),
                                        fontWeight: FontWeight.w600,
                                      ),
                                      Row(
                                        spacing: 10,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          CustomTextWidget(
                                            text:
                                                "$currencySymbol ${product?.productDiscountPrice?.toStringAsFixed(2) ?? "0"}",
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          product?.productDiscountPrice != null
                                              ? Row(
                                                children: [
                                                  CustomTextWidget(
                                                    text: "$currencySymbol ",
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    fontColor:
                                                        Theme.of(
                                                          context,
                                                        ).textTheme.titleSmall!.color,
                                                  ),
                                                  CustomTextWidget(
                                                    textLineThrough: true,
                                                    text:
                                                        "${product?.productPrice?.toStringAsFixed(2) ?? "0"}",
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    fontColor:
                                                        Theme.of(
                                                          context,
                                                        ).textTheme.titleSmall!.color,
                                                  ),
                                                ],
                                              )
                                              : Container(),
                                          product?.productDiscountPrice != null
                                              ? Container(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 3,
                                                ),
                                                margin: EdgeInsets.symmetric(vertical: 3),
                                                decoration: BoxDecoration(
                                                  color: AppColors.priceBGColor,
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: CustomTextWidget(
                                                  text: "${discount.toStringAsFixed(1)}%",
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w600,
                                                  fontColor:
                                                      Theme.of(context).textTheme.labelSmall!.color,
                                                ),
                                              )
                                              : Container(),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              product?.description == ""
                                  ? SizedBox()
                                  : Container(
                                    alignment: Alignment.center,
                                    width: MediaQuery.of(context).size.width,
                                    height: (product?.description?.length ?? 0) > 400 ? null : 200,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Theme.of(
                                          context,
                                        ).textTheme.titleSmall!.color!.withAlpha(150),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: HtmlWidget(
                                        "${product?.description ?? "No Description Found".tr}",
                                      ),
                                    ),
                                  ),
                            ],
                          ),
                        );
                      }),
                      Obx(
                        () =>
                            controller.isLoading.isTrue
                                ? SizedBox(
                                  height: 225,
                                  child: ListView.builder(
                                    padding: EdgeInsets.all(8),
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    itemCount: 10,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: const EdgeInsets.only(right: 10),
                                        child: CustomOfferShimmer(),
                                      );
                                    },
                                  ),
                                )
                                : SizedBox(
                                  height: 225,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      primary: false,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: controller.relatedProductListData.length,
                                      itemBuilder: (context, index) {
                                        return RelatedProductCard(
                                          product: controller.relatedProductListData[index],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                      ),
                    ],
                  ),
        ),
      ),
      bottomNavigationBar: Obx(
        () =>
            controller.isLoading.isTrue
                ? Container(height: 1)
                : controller.productData.value == null
                ? SizedBox()
                : SizedBox(
                  height: 70,
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomButtonWidget(
                        buttonName: "Add To Cart".tr,
                        onTap: () async {
                          if (controller.productID.value == "") {
                            CommonSnackBarMessage.errorMessage(
                              text: "Invalid Product ID Found, Please Contact with Admin".tr,
                            );
                            return;
                          }
                          await CartStorageData.saveCartItem(
                            productId: controller.productID.value,
                            quantity: 1,
                          );
                        },
                        width: MediaQuery.of(context).size.width / 3,
                        buttonColor: Theme.of(context).cardColor,
                        textColor: Theme.of(context).primaryColor,
                      ),
                      CustomButtonWidget(
                        buttonName: "Buy Now".tr,
                        onTap: () {
                          Get.to(() => CheckoutView(), arguments: "${controller.productID.value}");
                        },
                        width: MediaQuery.of(context).size.width / 3,
                        textColor: Theme.of(context).cardColor,
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}
