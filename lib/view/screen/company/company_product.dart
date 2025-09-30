import 'package:pharmahouse/controller/ui/common.dart';
import 'package:pharmahouse/controller/ui/product/all_product.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/view/screen/product/all_product/product_card.dart';
import 'package:pharmahouse/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../widgets/shimmer/custom_product_shimmer.dart';

class CompanyProductView extends StatelessWidget {
  CompanyProductView({super.key, required this.companyID});
  final CommonController controller = Get.put(CommonController());
  final String companyID;
  @override
  Widget build(BuildContext context) {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   controller.updateCategoryIndex(0);
    //   controller.toggleFilter(companyId: companyID);
    // });

    return Scaffold(
      appBar: CustomAppBar(controller: controller, context: context, leadingWidth: 30),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 8,
          children: [
            Obx(
              () => controller.isLoading.isTrue
                  ? ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(color: Colors.grey.withAlpha(100)),
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : SizedBox(
                      height: 60,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.categoriesListData.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 4.0),
                            child: Obx(() => InkWell(
                                  onTap: () {
                                    // controller.updateCategoryIndex(index);
                                    //
                                    // controller.toggleFilter(
                                    //     companyId: companyID,
                                    //     categoryId:
                                    //         controller.categoriesListData[index].id.toString());
                                  },
                                  child: Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                          // color: controller.currentCategoryIndex.value == index
                                          //     ? Theme.of(context).primaryColor
                                          //     : Colors.grey,
                                          width: 2),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Image.network(
                                        controller.categoriesListData[index].categoryLogo ?? '',
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                )),
                          );
                        },
                      ),
                    ),
            ),
            // Expanded(
            //   child: SingleChildScrollView(
            //     child: Obx(
            //       // () => controller.isFilter.isTrue
            //       //     ? Center(child: CustomProductCardShimmer())
            //       () => ListView.builder(
            //         shrinkWrap: true,
            //         physics: const NeverScrollableScrollPhysics(),
            //         itemCount: controller.companyListData.length,
            //         itemBuilder: (context, index) {
            //           final ProductModel product = controller.companyListData[index];
            //           return ProductCard(
            //             product: product,
            //           );
            //         },
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
