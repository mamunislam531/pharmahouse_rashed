import 'dart:developer';

import 'package:pharmahouse/controller/api/product/details.dart';
import 'package:pharmahouse/controller/api/product/related_product.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/model/product_details.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class ProductDetailsController extends GetxController {
  var isLoading = false.obs;
  var currentIndex = 0.obs;
  RxList<String> imageUrls = <String>[].obs;

  RxList<ProductModel> relatedProductListData = <ProductModel>[].obs;
  String productSlug = "";
  RxString productID = "".obs;

  void shareProduct() {
    final shareText =
        'Brand: ${productData.value?.companyId?.companyName} Name :  ${productData.value?.productName} Find here : ${generateProductUrl()}';
    log("==========================");
    log("$shareText");
    log("==========================");
    Share.share(shareText);
  }

  String generateProductUrl() {
    return 'https://dreampharma.classicitltd.com/product-details/${productData.value?.productSlug ?? ""}?image=${productData.value?.mainImage}';
  }

  @override
  void onInit() {
    super.onInit();
    internetCheck();
  }

  Rxn<ProductDetailsModel> productData = Rxn<ProductDetailsModel>();
  internetCheck() async {
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    // productSlug = await Get.arguments["productSlug"];
    productSlug = Get.arguments ?? "";
    getData();
  }

  Future<void> getData() async {
    isLoading.value = true;

    productData.value = await ProductDetailsService.service(productSlug);
    imageUrls.clear();
    log("===============productData.value: ${productData.value}");
    if (productData.value != null) {
      productID.value = productData.value?.sId ?? "";
      if (productData.value!.otherImages != null && productData.value!.otherImages!.isNotEmpty) {
        imageUrls.addAll(
          productData.value!.otherImages!
              .where((item) => item.otherImage != null)
              .map((item) => item.otherImage!),
        );

        if (productData.value!.mainImage != null) {
          imageUrls.add(productData.value!.mainImage!);
        }
      } else {
        if (productData.value!.mainImage != null) {
          imageUrls.add(productData.value!.mainImage!);
        } else {
          imageUrls.addAll(
            productData.value!.otherImages!
                .where((item) => item.otherImage != null)
                .map((item) => item.otherImage!),
          );
        }
      }
    } else {
      productData.value = null;
      isLoading.value = false;
    }

    relatedProductListData.value = await RelatedProductService.service(productSlug);
    isLoading.value = false;
  }

  void updateIndex(int index) {
    currentIndex.value = index;
  }

  @override
  void dispose() {
    super.dispose();
    imageUrls.clear();
    productData.value = null;
    isLoading.value = false;
  }
}
