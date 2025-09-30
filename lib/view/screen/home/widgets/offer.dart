import 'package:pharmahouse/controller/ui/home/home.dart';
import 'package:pharmahouse/view/screen/product/offer_product/offer_product.dart';
import 'package:pharmahouse/view/screen/product/offer_product/widgets/offer_sale.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/shimmer/custom_offer_shimmer.dart';

class HomeOfferProduct extends StatelessWidget {
  const HomeOfferProduct({super.key, required this.controller});
  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomTextWidget(
              text: 'Offers'.tr,
              fontWeight: FontWeight.w600,
              fontSize: 16,
              fontColor: Theme.of(context).textTheme.titleMedium!.color!,
            ),
            InkWell(
              onTap: () {
                Get.to(() => OfferProductView());
              },
              child: CustomTextWidget(
                text: 'View All'.tr,
                fontWeight: FontWeight.normal,
                fontSize: 14,
                fontColor: Theme.of(context).textTheme.titleLarge!.color!,
              ),
            )
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 215,
          child: Obx(
            () => controller.isLoading.value
                ? ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: CustomOfferShimmer(),
                      );
                    },
                  )
                : ListView.builder(
                    controller: controller.offerScrollController,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.offerProductListData.length >= 6
                        ? 6
                        : controller.offerProductListData.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: OfferProductCard(
                          product: controller.offerProductListData[index],
                          maxLine: 2,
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
