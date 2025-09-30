import 'package:pharmahouse/controller/ui/home/home.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/view/screen/product/all_product/product_card.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_product_shimmer.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JustForYouProduct extends StatelessWidget {
  const JustForYouProduct({super.key, required this.controller});
  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomTextWidget(
              text: 'Just For You'.tr,
              fontWeight: FontWeight.w600,
              fontSize: 16,
              fontColor: Theme.of(context).textTheme.titleMedium!.color!,
            ),
          ],
        ),
        SizedBox(height: 10),
        Obx(
          () => controller.isLoading.value
              ? CustomProductCardShimmer()
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.jusForYouProductListData.length,
                  itemBuilder: (context, index) {
                    final ProductModel product = controller.jusForYouProductListData[index];
                    return ProductCard(product: product);
                  },
                ),
        ),
      ],
    );
  }
}
