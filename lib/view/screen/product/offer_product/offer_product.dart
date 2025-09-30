import 'package:pharmahouse/controller/ui/product/offer_product.dart';
import 'package:pharmahouse/view/screen/product/offer_product/widgets/offer_sale.dart';
import 'package:pharmahouse/view/widgets/custom_appbar.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import '../../../widgets/shimmer/custom_offer_shimmer.dart';

class OfferProductView extends StatelessWidget {
  OfferProductView({super.key});
  final OfferProductListController controller = Get.put(OfferProductListController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        controller: controller,
        context: context,
        onChanged: (search) {
          controller.getFilterData(search);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Obx(
              //   () => controller.isLoading.isTrue
              //       ? const Center(child: CircularProgressIndicator())
              //       : SizedBox(
              //           height: 50,
              //           child: ListView.builder(
              //             scrollDirection: Axis.horizontal,
              //             itemCount: controller.companyListData.length,
              //             itemBuilder: (context, index) {
              //               return Padding(
              //                 padding: const EdgeInsets.all(4.0),
              //                 child: Obx(() => InkWell(
              //                       onTap: () {
              //                         // controller.currentBrand.value = index;
              //                         Get.to(() => CategoryView());
              //                       },
              //                       child: Container(
              //                         decoration: BoxDecoration(
              //                           borderRadius: BorderRadius.circular(10),
              //                           color: controller.currentBrand.value == index ? Theme.of(context).primaryColor : Colors.transparent,
              //                           border: Border.all(
              //                             color: Theme.of(context).textTheme.titleSmall?.color?.withAlpha(100) ?? Colors.grey,
              //                           ),
              //                         ),
              //                         padding: EdgeInsets.symmetric(horizontal: 16),
              //                         alignment: Alignment.center,
              //                         child: CustomTextWidget(
              //                           text: controller.companyListData[index].companyName ?? "",
              //                           fontColor: controller.currentBrand.value == index
              //                               ? Theme.of(context).cardTheme.color ?? Colors.white
              //                               : Theme.of(context).textTheme.titleMedium?.color?.withAlpha(200) ?? Colors.black,
              //                         ),
              //                       ),
              //                     )),
              //               );
              //             },
              //           ),
              //         ),
              // ),
              CustomTextWidget(text: "Offer Product".tr, fontSize: 16, fontWeight: FontWeight.bold),
              Obx(
                () => controller.isLoading.isTrue
                    ? Center(
                        child: MasonryGridView.builder(
                        shrinkWrap: true,
                        primary: false,
                        gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: CustomOfferShimmer(),
                          );
                        },
                      ))
                    : controller.searchProductListData.isEmpty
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
                        : MasonryGridView.builder(
                            shrinkWrap: true,
                            crossAxisSpacing: 4,
                            primary: false,
                            gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                            itemCount: controller.searchProductListData.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: OfferProductCard(
                                  product: controller.searchProductListData[index],
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
