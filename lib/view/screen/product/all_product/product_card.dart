import 'dart:developer';

import 'package:pharmahouse/app/routes/route_names.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/common_function/common_function.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/screen/product/details/details.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    double discount = 0.0;
    if (product.productDiscountPrice != null) {
      double pPrice = double.parse(product.productPrice?.toString() ?? "0");
      double dPrice = double.parse(product.productDiscountPrice?.toString() ?? "0");
      discount = (pPrice - dPrice) / pPrice * 100;
    }
    String formattedString =
        "${product.category?.categoryName ?? ""}- ${product.productName ?? ""} (${product.productUnit ?? ""})";
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: InkWell(
        onTap: () {
          // Get.toNamed(RouteName.productDetailsRoute.replaceAll(':slug', product.productSlug!));
          Get.toNamed(RouteName.productDetailsRoutes, arguments: product.productSlug!);
        },
        child: Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(10),
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 100,
                    height: formattedString.length > 30 ? 110 : 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      image: DecorationImage(
                        fit: BoxFit.fill,
                        image: NetworkImage("${product.mainImage}"),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 3, right: 3, bottom: 3),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextWidget(
                            text: "${formattedString}",
                            maxLine: 2,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          CustomTextWidget(
                            text: '${product.company?.companyName ?? ""}'.tr,
                            fontSize: 12,
                            fontColor: Theme.of(
                              context,
                            ).textTheme.titleMedium!.color?.withAlpha(100),
                            fontWeight: FontWeight.w600,
                          ),
                          Wrap(
                            spacing: 10,
                            alignment: WrapAlignment.start,
                            runAlignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              CustomTextWidget(
                                textLineThrough:
                                    product.productDiscountPrice != null ? true : false,
                                text:
                                    "$currencySymbol ${product.productPrice?.toStringAsFixed(2) ?? ""}",
                                fontSize: 13,
                                fontWeight:
                                    product.productDiscountPrice != null
                                        ? FontWeight.w600
                                        : FontWeight.bold,
                                fontColor:
                                    product.productDiscountPrice != null
                                        ? Theme.of(context).textTheme.titleSmall!.color
                                        : null,
                              ),
                              product.productDiscountPrice != null
                                  ? Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    margin: EdgeInsets.symmetric(vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.priceBGColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: CustomTextWidget(
                                      text: "${discount.toStringAsFixed(1)}%",
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      fontColor: Theme.of(context).textTheme.labelSmall!.color,
                                    ),
                                  )
                                  : Container(),
                            ],
                          ),
                          product.productDiscountPrice != null
                              ? Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: CustomTextWidget(
                                  text:
                                      "$currencySymbol ${product.productDiscountPrice?.toStringAsFixed(2) ?? ""}",
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  fontColor: Theme.of(context).textTheme.labelSmall!.color,
                                ),
                              )
                              : Container(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 5,
              right: 5,
              child: InkWell(
                child: Icon(Icons.shopping_cart_outlined, color: Theme.of(context).primaryColor),
                onTap: () async {
                  await CartStorageData.saveCartItem(productId: product.id ?? "", quantity: 1);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
