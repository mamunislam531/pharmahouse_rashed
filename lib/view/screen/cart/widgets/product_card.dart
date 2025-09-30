
import 'package:pharmahouse/controller/ui/cart.dart';
import 'package:pharmahouse/model/cart_product.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/common_function/common_function.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CartProductCard extends StatelessWidget {
  const CartProductCard({super.key, required this.product, required this.controller, required this.index});
  final CartProductListModel product;
  final int index;
  final CartProductListController controller;

  @override
  Widget build(BuildContext context) {
    double discount = 0.0;
    if (product.productDiscountPrice != null) {
      double pPrice = double.parse(product.productPrice?.toString() ?? "0");
      double dPrice = double.parse(product.productDiscountPrice?.toString() ?? "0");
      discount = (pPrice - dPrice) / pPrice * 100;
    }
    String pName = "${product.categoryId?.categoryName ?? ""} - ${product.productName ?? ""} (${product.productUnit ?? ""})";
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Card(
          margin: EdgeInsets.symmetric(vertical: 10),
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: pName.length > 35 ? 110 : 90,
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: NetworkImage("${product.mainImage}"),
                  ),
                ),
              ),
              SizedBox(width: 5),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                        text: pName,
                        maxLine: 2,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      CustomTextWidget(
                        text: "${product.brandId?.brandName ?? "No Brand".tr}",
                        maxLine: 2,
                        fontSize: 12,
                        fontColor: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(150),
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          CustomTextWidget(
                            textLineThrough: product.productDiscountPrice != null ? true : false,
                            text: "$currencySymbol ${product.productPrice?.toStringAsFixed(2) ?? ""}",
                            fontSize: 12,
                            fontWeight: product.productDiscountPrice != null ? FontWeight.w300 : FontWeight.w600,
                            fontColor: product.productDiscountPrice != null ? Theme.of(context).textTheme.labelSmall!.color!.withAlpha(200) : null,
                          ),
                          product.productDiscountPrice != null
                              ? Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  margin: EdgeInsets.symmetric(horizontal: 3),
                                  decoration: BoxDecoration(color: AppColors.priceBGColor, borderRadius: BorderRadius.circular(8)),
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
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: product.productDiscountPrice != null
                                ? CustomTextWidget(
                                    text: "$currencySymbol ${product.productDiscountPrice?.toStringAsFixed(2) ?? ""}",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    fontColor: Theme.of(context).textTheme.labelSmall!.color!.withAlpha(200),
                                  )
                                : Container(),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: 100,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).primaryColor.withAlpha(20),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        controller.incrementDecrementFun(isIncrement: false, index: index);
                                      },
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Theme.of(context).primaryColor.withAlpha(50),
                                        child: Icon(Icons.remove, color: Theme.of(context).primaryColor),
                                      ),
                                    ),
                                    Expanded(
                                      child: TextField(
                                        controller: controller.qtyController[index],
                                        onChanged: (value) {
                                          controller.incrementDecrementFun(isIncrement: false, index: index, value: value);
                                        },
                                        textAlign: TextAlign.center,
                                        cursorColor: Theme.of(context).primaryColor,
                                        keyboardType: const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                          LengthLimitingTextInputFormatter(4),
                                        ],
                                        style: TextStyle(fontSize: 14),
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(vertical: 6),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        controller.incrementDecrementFun(isIncrement: true, index: index);
                                      },
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Theme.of(context).primaryColor,
                                        child: Icon(Icons.add, color: Theme.of(context).cardColor),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: -10,
          child: IconButton(
            color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(200),
            icon: Icon(
              Icons.cancel_outlined,
              color: Theme.of(context).textTheme.titleMedium!.color!.withAlpha(150),
            ),
            onPressed: () {
              CartStorageData().removeCartItem(productId: product.sId ?? "");
              controller.productListData.removeAt(index);
            },
          ),
        )
      ],
    );
  }
}
