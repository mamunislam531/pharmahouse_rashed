import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../controller/ui/product/details.dart';
import '../../../../../utils/common_function/common_function.dart';

class RelatedProductCard extends StatelessWidget {
  RelatedProductCard({
    Key? key,
    required this.product,
  }) : super(key: key);

  final ProductModel product;
  final ProductDetailsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    RxDouble discount = 0.0.obs;
    if (product.productDiscountPrice != null) {
      double pPrice = double.parse(product.productPrice?.toString() ?? "0");
      double dPrice = double.parse(product.productDiscountPrice?.toString() ?? "0");
      discount.value = (pPrice - dPrice) / pPrice * 100;
    }

    return InkWell(
      onTap: () async {
        controller.productSlug = product.productSlug ?? "";

        controller.getData();

        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => ProductDetailsView(),
        //   ),
        // );
      },
      child: Container(
        height: 200,
        width: 160,
        margin: EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(150)),
        ),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(8.0),
                    width: MediaQuery.of(context).size.width / 2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(fit: BoxFit.fill, image: NetworkImage("${product.mainImage}")),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                        text: "${product.productName ?? ""}",
                        maxLine: 2,
                      ),
                      product.productDiscountPrice != null
                          ? Row(
                              spacing: 10,
                              children: [
                                CustomTextWidget(
                                  textLineThrough: true,
                                  text: "$currencySymbol ${product.productPrice?.toStringAsFixed(2) ?? ""}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  fontColor: Theme.of(context).textTheme.titleSmall!.color,
                                ),
                                product.productDiscountPrice != null
                                    ? Container(
                                        padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                                        margin: EdgeInsets.symmetric(vertical: 3),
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
                            )
                          : Container(),
                      CustomTextWidget(
                        text: "$currencySymbol ${product.productDiscountPrice?.toStringAsFixed(2) ?? ""}",
                        fontSize: 14,
                        fontColor: Theme.of(context).textTheme.labelSmall!.color,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: -8,
              right: -8,
              child: IconButton(
                icon: Icon(
                  Icons.shopping_cart_outlined,
                  color: Theme.of(context).primaryColor,
                ),
                onPressed: () async {
                  await CartStorageData.saveCartItem(productId: product.id ?? "", quantity: 1);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
