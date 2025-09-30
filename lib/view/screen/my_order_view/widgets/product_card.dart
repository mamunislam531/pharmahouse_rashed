import 'package:pharmahouse/controller/ui/my_order_view.dart';
import 'package:pharmahouse/model/my_order/my_order_view.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrderProductCard extends StatelessWidget {
  const MyOrderProductCard({super.key, required this.product, required this.controller});
  final OrderProducts product;
  final MyOrderDetailsController controller;

  @override
  Widget build(BuildContext context) {
    var pName = "${product.productId?.productName ?? ""} - (${product.productId?.productUnit ?? ""})";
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
                      "${product.productId?.mainImage}",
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
                      fontColor: Colors.black87,
                      fontWeight: FontWeight.w400,
                    ),
                    CustomTextWidget(
                      text: "${product.productId?.companyId?.companyName?.toUpperCase() ?? " "}",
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
                            text: "${product.productQuantity ?? ""}",
                            style: TextStyle(
                              color: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(150),
                              fontSize: 12,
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
                                text: "${product.productPrice?.toStringAsFixed(2) ?? ""}",
                                style: TextStyle(
                                  color: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(150),
                                  fontSize: 12,
                                ),
                              ),
                            ])),
                            Expanded(
                              child: CustomTextWidget(
                                text: "MRP : ${product.productMainPrice?.toStringAsFixed(2) ?? ""}",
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
                          "${(product.productPrice ?? "")} * ${(product.productQuantity ?? "")} = ${double.parse(product.productPrice.toString()) * double.parse(product.productQuantity.toString())}  $currency",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontColor: Colors.black54,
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
