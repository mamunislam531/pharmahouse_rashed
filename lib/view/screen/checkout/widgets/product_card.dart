import 'package:pharmahouse/controller/ui/checkout.dart';
import 'package:pharmahouse/model/cart_product.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutProductCard extends StatelessWidget {
  const CheckoutProductCard({super.key, required this.product, required this.controller});
  final CartProductListModel product;
  final CheckoutController controller;

  @override
  Widget build(BuildContext context) {
    var pName = "${product.categoryId?.categoryName ?? ""}-${product.productName ?? ""} (${product.productUnit ?? ""})";
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Card(
        child: Container(
          padding: const EdgeInsets.all(2.0),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: pName.length > 29 ? 112 : 90,
                width: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: NetworkImage(
                      "${product.mainImage}",
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomTextWidget(
                      text: pName,
                      maxLine: 2,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    CustomTextWidget(
                      text: product.brandId?.brandName ?? "Company Not Found".tr,
                      maxLine: 2,
                      fontSize: 12,
                      fontColor: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(150),
                    ),
                    Wrap(
                      spacing: 15,
                      children: [
                        RichText(
                            text: TextSpan(children: [
                          TextSpan(
                            text: "Order Quantity : ".tr,
                            style: TextStyle(
                              color: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(150),
                              fontSize: 12,
                            ),
                          ),
                          TextSpan(
                            text: "${product.cartQty ?? ""}",
                            style: TextStyle(
                              color: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(200),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ])),
                        Row(
                          spacing: 10,
                          children: [
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                text: "Price : ".tr,
                                style: TextStyle(
                                  color: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(150),
                                  fontSize: 12,
                                ),
                              ),
                              TextSpan(
                                text: "${product.productDiscountPrice?.toStringAsFixed(2) ?? ""}",
                                style: TextStyle(
                                  color: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(200),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ])),
                            Expanded(
                              child: CustomTextWidget(
                                text: "MRP : ${product.productPrice?.toStringAsFixed(2) ?? ""}",
                                fontSize: 12,
                                textLineThrough: true,
                                fontColor: AppColors.priceTextColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    CustomTextWidget(
                      text:
                          "${(product.productDiscountPrice ?? "")} * ${(product.cartQty ?? "")} = ${double.parse(product.productDiscountPrice.toString()) * double.parse(product.cartQty.toString())}  $currency",
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontColor: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(200),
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
}
