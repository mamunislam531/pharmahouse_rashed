import 'package:pharmahouse/controller/ui/common.dart';
import 'package:pharmahouse/view/screen/product/all_product/all_product.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../controller/ui/product/all_product.dart';

class CategoryView extends StatelessWidget {
  CategoryView({super.key});
  final CommonController categoryController = Get.find();
  final AllProductListController allProductListController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).cardColor),
          onPressed: () {
            Get.back();
          },
        ),
        centerTitle: false,
        title: Row(
          children: [
            CustomTextWidget(
              text: 'Categories'.tr,
              fontWeight: FontWeight.bold,
              fontColor: Theme.of(context).cardColor,
              fontSize: 16,
            ),
            Obx(
              () => CustomTextWidget(
                text: ' - ${categoryController.categoriesListData.length}'.tr,
                fontWeight: FontWeight.bold,
                fontColor: Theme.of(context).cardColor,
                fontSize: 16,
              ),
            )
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(
          () => categoryController.isLoading.isTrue
              ? Wrap(
                  children: List.generate(
                      21,
                      (index) => Padding(
                            padding: const EdgeInsets.only(left: 4, right: 4, bottom: 4),
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.29,
                                height: MediaQuery.of(context).size.width * 0.29,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: Colors.grey.withAlpha(100)),
                                ),
                              ),
                            ),
                          )),
                )
              : GridView.builder(
                  itemCount: categoryController.categoriesListData.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: .9,
                      mainAxisSpacing: 2,
                      crossAxisSpacing: 3,
                      crossAxisCount: 3),
                  itemBuilder: (context, index) => InkWell(
                    onTap: () {
                      Get.to(
                          () => AllProductView(
                                categoryID: categoryController.categoriesListData[index].id,
                                leading: IconButton(
                                    onPressed: () {
                                      Get.back();
                                    },
                                    icon: Icon(Icons.arrow_back)),
                                leadingWidth: 35,
                              ),
                          arguments: {
                            "from": "category",
                            "id": "${categoryController.categoriesListData[index].id}",
                            "name": "${categoryController.categoriesListData[index].categoryName}",
                          });
                    },
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.29,
                                height: MediaQuery.of(context).size.width * 0.29,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: NetworkImage(
                                        categoryController.categoriesListData[index].categoryLogo ??
                                            ""),
                                  ),
                                ),
                              ),
                            ),
                            CustomTextWidget(
                              text: categoryController.categoriesListData[index].categoryName
                                      ?.toUpperCase() ??
                                  "",
                              maxLine: 2,
                              fontSize: 12,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
