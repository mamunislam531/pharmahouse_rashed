// import 'dart:developer';
//
// import 'package:bottom_sheet/bottom_sheet.dart';
// import 'package:pharmahouse/controller/ui/product/all_product.dart';
// import 'package:pharmahouse/model/product.dart';
// import 'package:pharmahouse/view/screen/product/all_product/product_card.dart';
// import 'package:pharmahouse/view/widgets/custom_appbar.dart';
// import 'package:pharmahouse/view/widgets/custom_button.dart';
// import 'package:pharmahouse/view/widgets/custom_text.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../widgets/shimmer/custom_categoris_shimmer.dart';
// import '../../../widgets/shimmer/custom_product_shimmer.dart';
//
// class AllProductView extends StatelessWidget {
//   AllProductView({super.key, this.leading, this.leadingWidth, this.categoryID});
//   final AllProductListController controller = Get.put(AllProductListController());
//   final Widget? leading;
//   final double? leadingWidth;
//   final String? categoryID;
//
//   @override
//   Widget build(BuildContext context) {
//     var categoryId;
//
//     WidgetsBinding.instance.addPostFrameCallback(
//       (_) {
//         controller.toggleFilter(categoryId: categoryID ?? "");
//         categoryId = categoryID;
//       },
//     );
//
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (didPop) async {
//         if (!didPop) {
//           Get.back();
//           controller.getRestoreData();
//         }
//       },
//       child: Scaffold(
//         appBar: CustomAppBar(
//           leadingWidth: leadingWidth,
//           leading: leading,
//           controller: controller,
//           context: context,
//           onChanged: (search) {
//             controller.searchText.value = search.toString();
//             if (search.isNotEmpty) {
//               controller.getFilterData();
//             }
//           },
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       CustomTextWidget(
//                         text: 'Currently Loaded'.tr,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 16,
//                         fontColor: Theme.of(context).textTheme.titleMedium!.color!,
//                       ),
//                       Obx(
//                         () => CustomTextWidget(
//                           text: ' - ${controller.productListData.length}'.tr,
//                           fontWeight: FontWeight.w600,
//                           fontSize: 16,
//                           fontColor: Theme.of(context).textTheme.titleMedium!.color!,
//                         ),
//                       )
//                     ],
//                   ),
//                   IconButton(
//                     onPressed: () {
//                       openFullScreenBottomSheet(controller, context, categoryId);
//                     },
//                     icon: const Icon(Icons.tune_outlined),
//                   ),
//                 ],
//               ),
//               Expanded(
//                 child: Obx(
//                   () => controller.isFilter.isTrue
//                       ? Center(child: CustomProductCardShimmer())
//                       : controller.searchProductListData.isEmpty
//                           ? Center(
//                               child: SingleChildScrollView(
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Image.asset(
//                                       "assets/no_cart.png",
//                                       height: 200,
//                                       width: 200,
//                                     ),
//                                     CustomTextWidget(
//                                       text: "Product Not Found.!!".tr,
//                                       fontColor: Colors.black54,
//                                     ),
//                                     SizedBox(height: 100)
//                                   ],
//                                 ),
//                               ),
//                             )
//                           : ListView.builder(
//                               shrinkWrap: true,
//                               controller: controller.scrollController,
//                               itemCount: controller.searchProductListData.length,
//                               itemBuilder: (context, index) {
//                                 final ProductModel product =
//                                     controller.searchProductListData[index];
//                                 return ProductCard(product: product);
//                               },
//                             ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// void openFullScreenBottomSheet(AllProductListController controller, context, categoryId) {
//   showFlexibleBottomSheet(
//     bottomSheetColor: Theme.of(context).cardTheme.color,
//     minHeight: 0,
//     initHeight: 0.6,
//     maxHeight: 0.6,
//     context: context,
//     isExpand: false,
//     builder: (BuildContext context, ScrollController scrollController, double bottomSheetOffset) {
//       return Material(
//         color: Colors.transparent,
//         borderRadius:
//             const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Theme.of(context).cardTheme.color,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
//           ),
//           child: ListView(
//             controller: scrollController,
//             shrinkWrap: true,
//             children: [
//               Column(
//                 children: [
//                   CustomTextWidget(
//                     text: 'Filter'.tr,
//                     fontWeight: FontWeight.w600,
//                     fontSize: 24,
//                     fontColor: Theme.of(context).primaryColor,
//                   ),
//                   Column(
//                     children: [
//                       SizedBox(height: 10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           CustomTextWidget(
//                             text: 'Company'.tr,
//                             fontWeight: FontWeight.w600,
//                             fontSize: 16,
//                             fontColor: Theme.of(context).textTheme.titleMedium!.color!,
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 10),
//                       Obx(
//                         () => controller.isLoading.isTrue
//                             ? CategoryShimmerWidget()
//                             : SizedBox(
//                                 height: 60,
//                                 child: ListView.builder(
//                                   scrollDirection: Axis.horizontal,
//                                   itemCount: controller.companyListData.length,
//                                   itemBuilder: (context, index) {
//                                     final e = controller.companyListData[index];
//                                     return Padding(
//                                       padding: const EdgeInsets.only(right: 4),
//                                       child: Obx(() {
//                                         return InkWell(
//                                           onTap: () {
//                                             controller.updateCompanyIndex(index);
//                                             controller.selectedCompanyId.value = e.id.toString();
//                                           },
//                                           child: Container(
//                                             width: 60,
//                                             height: 60,
//                                             decoration: BoxDecoration(
//                                               borderRadius: BorderRadius.circular(5),
//                                               border: Border.all(
//                                                 color: controller.currentCompanyIndex.value == index
//                                                     ? Theme.of(context).primaryColor
//                                                     : Colors.grey.shade400,
//                                               ),
//                                             ),
//                                             child: Padding(
//                                               padding: const EdgeInsets.all(2.0),
//                                               child: Image.network(
//                                                 e.companyLogo ?? '',
//                                                 fit: BoxFit.fill,
//                                               ),
//                                             ),
//                                           ),
//                                         );
//                                       }),
//                                     );
//                                   },
//                                 ),
//                               ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 10),
//                   Column(
//                     children: [
//                       SizedBox(height: 10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           CustomTextWidget(
//                             text: 'Categories'.tr,
//                             fontWeight: FontWeight.w600,
//                             fontSize: 16,
//                             fontColor: Theme.of(context).textTheme.titleMedium!.color!,
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 10),
//                       Obx(
//                         () => controller.isLoading.isTrue
//                             ? CategoryShimmerWidget()
//                             : SizedBox(
//                                 height: 50,
//                                 child: ListView.builder(
//                                   scrollDirection: Axis.horizontal,
//                                   itemCount: controller.categoriesListData.length,
//                                   itemBuilder: (context, index) {
//                                     if (categoryId != null &&
//                                         controller.categoriesListData[index].id?.toString() ==
//                                             categoryId.toString()) {
//                                       log(categoryId.toString());
//                                       controller.updateCategoryIndex(index);
//                                       controller.selectedCategoryId.value = categoryId.toString();
//                                     }
//
//                                     return Padding(
//                                       padding: const EdgeInsets.all(4.0),
//                                       child: Obx(() => InkWell(
//                                             onTap: () {
//                                               controller.updateCategoryIndex(index);
//
//                                               controller.selectedCategoryId.value = controller
//                                                   .categoriesListData[index].id
//                                                   .toString();
//                                             },
//                                             child: Container(
//                                               decoration: BoxDecoration(
//                                                 borderRadius: BorderRadius.circular(10),
//                                                 color:
//                                                     controller.currentCategoryIndex.value == index
//                                                         ? Theme.of(context).primaryColor
//                                                         : Colors.transparent,
//                                                 border: Border.all(
//                                                   color: Theme.of(context)
//                                                           .textTheme
//                                                           .titleSmall
//                                                           ?.color
//                                                           ?.withAlpha(100) ??
//                                                       Colors.grey,
//                                                 ),
//                                               ),
//                                               padding: const EdgeInsets.symmetric(horizontal: 16),
//                                               alignment: Alignment.center,
//                                               child: CustomTextWidget(
//                                                 text: controller
//                                                         .categoriesListData[index].categoryName ??
//                                                     "",
//                                                 fontColor:
//                                                     controller.currentCategoryIndex.value == index
//                                                         ? Theme.of(context).cardTheme.color ??
//                                                             Colors.white
//                                                         : Theme.of(context)
//                                                                 .textTheme
//                                                                 .titleMedium
//                                                                 ?.color
//                                                                 ?.withAlpha(200) ??
//                                                             Colors.black,
//                                               ),
//                                             ),
//                                           )),
//                                     );
//                                   },
//                                 ),
//                               ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 10),
//                   CustomButtonWidget(
//                       textColor: Colors.white,
//                       buttonName: 'Search'.tr,
//                       onTap: () {
//                         controller.toggleFilter(
//                             categoryId: controller.selectedCategoryId.value,
//                             companyId: controller.selectedCompanyId.value);
//                         Get.back();
//                       }),
//                   SizedBox(height: 10),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }
