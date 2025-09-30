import 'dart:async';
import 'dart:developer';

import 'package:pharmahouse/controller/api/product/offer_product.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferProductListController extends GetxController {
  var isLoading = false.obs;
  var isFilter = false.obs;
  var currentBrand = 0.obs;
  RxBool isSearching = false.obs;
  TextEditingController searchController = TextEditingController();
  RxList<ProductModel> productListData = <ProductModel>[].obs;
  RxList<ProductModel> searchProductListData = <ProductModel>[].obs;
  // RxList<CompanyModel> companyListData = <CompanyModel>[].obs;
  // final CommonController commonController = Get.find();

  @override
  void onInit() {
    super.onInit();
    internetCheck();
  }

  internetCheck() async {
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    getData();
  }

  Future<void> getData() async {
    try {
      isLoading.value = true;
      productListData.value = await OfferProductService.service();
      searchProductListData.value = productListData;
    } catch (e) {
      log("Error fetching product list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Timer? _debounce;

  void getFilterData(String search) {
    log("Search++: $search");
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(
      Duration(milliseconds: 500),
      () async {
   
        if (search.isEmpty) {
          searchProductListData.value = productListData;
        } else {
          searchProductListData.value = await OfferProductService.service(searchTerm: search);
        }
        isLoading.value = false;
      },
    );
  }

  void dispose() {
    super.dispose();
    searchController.dispose();
    _debounce = null;
    isFilter.value = false;
    isLoading.value = false;
    productListData.value = [];
    searchProductListData.value = [];
    // companyListData.value = [];
    currentBrand.value = 0;
  }
}
