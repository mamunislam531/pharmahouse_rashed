import 'dart:async';
import 'dart:developer';

import 'package:pharmahouse/controller/api/product/all_product.dart';
import 'package:pharmahouse/controller/ui/common.dart';
import 'package:pharmahouse/model/category.dart';
import 'package:pharmahouse/model/company.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllProductListController extends GetxController {
  final ScrollController scrollAController = ScrollController();
  TextEditingController searchAController = TextEditingController();
  RxList<ProductModel> productAListData = <ProductModel>[].obs;
  final CommonController commonController = Get.put(CommonController());
  RxString selectedACateID = "".obs;
  RxString selectedACateName = "".obs;
  RxString selectedAComID = "".obs;
  RxString selectedAComName = "".obs;
  RxString searchTextA = "".obs;
  RxBool isSearching = false.obs;
  RxBool isLoading = false.obs;

  internetCheck() async {
    isLoading.value = true;
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    await fetchProductDataFunA();
  }

  fetchProductDataFunA() async {
    var productListA = await AllProductService.service(
        categoryId: selectedACateID.value,
        companyId: selectedAComID.value,
        searchTerm: searchTextA.value);
    productAListData.addAll(productListA);
    isLoading.value = false;
  }

  refreshFun({required String from}) {
    if (from == "ref") {
      selectedACateID.value = "";
      selectedAComID.value = "";
      selectedACateName.value = "";
      selectedAComName.value = "";
    }
    productAListData.clear();
    internetCheck();
  }

  fetchArgumentsData() async {
    var argData = await Get.arguments;
    if (argData != null) {
      if (argData['from'] == "category") {
        selectedACateName.value = argData['name'];
        selectedACateID.value = argData['id'];
        productAListData.clear();
        internetCheck();
      } else {
        selectedAComName.value = argData['name'];
        selectedAComID.value = argData['id'];
        productAListData.clear();
        internetCheck();
      }
    } else {
      productAListData.clear();
      internetCheck();
    }
  }

  //==================== OLD CODE ====================
  // var isLoading = false.obs;
  // var isFilter = false.obs;
  // int pageCount = 1;
  // RxBool isSearching = false.obs;
  // final ScrollController scrollController = ScrollController();
  // TextEditingController searchController = TextEditingController();
  // RxList<ProductModel> productListData = <ProductModel>[].obs;
  // RxList<ProductModel> searchProductListData = <ProductModel>[].obs;
  // RxList<CategoryModel> categoriesListData = <CategoryModel>[].obs;
  // RxList<CompanyModel> companyListData = <CompanyModel>[].obs;
  // RxString searchText = "".obs;
  //
  // // @override
  // // void onInit() {
  // //   super.onInit();
  // //   scrollController.addListener(() {
  // //     if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
  // //       if (searchText.isEmpty) {
  // //         pageCount++;
  // //         fetchData();
  // //       }
  // //     }
  // //   });
  // //   internetCheck();
  // // }
  //
  // internetCheck() async {
  //   if (!await ConnectionChecker.checkConnection()) {
  //     CommonSnackBarMessage.noInternetConnection();
  //     return;
  //   }
  //   pageCount = 1;
  //   isFilter.value = true;
  //   productListData.clear();
  //   fetchData();
  // }
  //
  // /// Fetch All Data
  // Future<void> fetchData() async {
  //   isLoading(true);
  //   var loadedData = await AllProductService.service(page: pageCount);
  //   productListData.addAll(loadedData);
  //   searchProductListData.value = productListData;
  //   categoriesListData.value = await commonController.categoriesListData;
  //   companyListData.value = await commonController.companyListData;
  //   isLoading(false);
  //   isFilter.value = false;
  // }
  //
  // Timer? _debounce;
  // void getFilterData() {
  //   if (_debounce?.isActive ?? false) _debounce!.cancel();
  //   _debounce = Timer(
  //     Duration(milliseconds: 500),
  //     () async {
  //       if (searchText.value.isEmpty) {
  //         searchProductListData.value = productListData;
  //       } else {
  //         searchProductListData.value =
  //             await AllProductService.service(searchTerm: searchText.value);
  //       }
  //     },
  //   );
  // }
  //
  // RxString selectedCategoryId = "".obs;
  // RxString selectedCompanyId = "".obs;
  //
  // void toggleFilter({String categoryId = "", String companyId = ""}) async {
  //   isFilter.value = true;
  //
  //   if (categoryId.isEmpty && companyId.isEmpty) {
  //     searchProductListData.value = productListData;
  //     isFilter.value = false;
  //   } else if (categoryId.isNotEmpty && companyId.isEmpty) {
  //     log("Searching  Category ID: $categoryId");
  //
  //     searchProductListData.value = await AllProductService.service(categoryId: categoryId);
  //     isFilter.value = false;
  //   } else if (categoryId.isEmpty && companyId.isNotEmpty) {
  //     log("Searching Company  ID: $companyId");
  //     searchProductListData.value = await AllProductService.service(companyId: companyId);
  //     isFilter.value = false;
  //   } else {
  //     log("Searching by both Category ID: $categoryId and Company ID: $companyId");
  //     searchProductListData.value =
  //         await AllProductService.service(categoryId: categoryId, companyId: companyId);
  //     isFilter.value = false;
  //   }
  //   isFilter.value = false;
  // }
  //
  // var currentCompanyIndex = 0.obs;
  //
  // var currentCategoryIndex = 0.obs;
  // void updateCompanyIndex(int index) {
  //   currentCompanyIndex.value = index;
  // }
  //
  // void updateCategoryIndex(int index) {
  //   currentCategoryIndex.value = index;
  // }
  //
  // getRestoreData() {
  //   searchProductListData.value = productListData;
  //
  //   isFilter.value = false;
  // }
  //
  // @override
  // void dispose() {
  //   super.dispose();
  //   searchController.dispose();
  //
  //   _debounce = null;
  //   isFilter.value = false;
  //   isLoading.value = false;
  //   productListData.value = [];
  //   searchProductListData.value = [];
  //   categoriesListData.value = [];
  //   companyListData.value = [];
  //   currentCategoryIndex.value = 0;
  //   currentCompanyIndex.value = 0;
  // }
}
