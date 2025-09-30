import 'package:pharmahouse/controller/api/home/banner.dart';
import 'package:pharmahouse/controller/api/product/just_for_you.dart';
import 'package:pharmahouse/controller/api/product/offer_product.dart';
import 'package:pharmahouse/controller/ui/nav_bar.dart';
import 'package:pharmahouse/model/product.dart';
import 'package:pharmahouse/utils/common_function/common_snackbar_message.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:pharmahouse/view/screen/category/category.dart';
import 'package:pharmahouse/view/screen/company/company.dart';
import 'package:pharmahouse/view/screen/product/offer_product/offer_product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isSearching = false.obs;
  TextEditingController searchController = TextEditingController();
  ScrollController categoryScrollController = ScrollController();
  ScrollController companyScrollController = ScrollController();
  ScrollController offerScrollController = ScrollController();
  ScrollController justForYouScrollController = ScrollController();
  RxBool isVersionMatched = true.obs;

  @override
  void onInit() {
    super.onInit();

    internetCheck();
    categoryScrollController.addListener(() {
      if (categoryScrollController.position.pixels ==
          categoryScrollController.position.maxScrollExtent) {
        Get.to(() => CategoryView());
      }
    });
    companyScrollController.addListener(() {
      if (companyScrollController.position.pixels ==
          companyScrollController.position.maxScrollExtent) {
        Get.to(() => CompanyListView());
      }
    });
    offerScrollController.addListener(() {
      if (offerScrollController.position.pixels == offerScrollController.position.maxScrollExtent) {
        Get.to(() => OfferProductView());
      }
    });
    justForYouScrollController.addListener(() {
      if (justForYouScrollController.position.pixels ==
          justForYouScrollController.position.maxScrollExtent) {
        BottomNavigationBarController bm = Get.find<BottomNavigationBarController>();
        bm.currentIndex.value = 1;
      }
    });
  }

  internetCheck() async {
    if (!await ConnectionChecker.checkConnection()) {
      CommonSnackBarMessage.noInternetConnection();
      return;
    }
    fetchBanners();
    getOfferProductData();
    getJustForYouProductData();
  }

  RxInt currentIndex = 0.obs;
  RxList<String> imageUrls = <String>[].obs;

  /// Fetch Banners from API
  Future<void> fetchBanners() async {
    isLoading.value = true;
    var banners = await BannerService().service();
    isLoading.value = false;

    if (banners.isNotEmpty) {
      imageUrls.assignAll(banners.map((e) => e["banner_image"].toString()).toList());
    }
  }

  /// Update current index for UI purposes
  void updateIndex(int index) {
    currentIndex.value = index;
  }

  /// Offer Product

  RxList<ProductModel> offerProductListData = <ProductModel>[].obs;

  Future<void> getOfferProductData() async {
    isLoading.value = true;
    offerProductListData.value = await OfferProductService.service();
  }

  /// Just For You
  RxList<ProductModel> jusForYouProductListData = <ProductModel>[].obs;
  Future<void> getJustForYouProductData() async {
    isLoading.value = true;
    jusForYouProductListData.value = await JustForYouProductService.service();

    isLoading.value = false;
  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
    imageUrls.clear();
    offerProductListData.clear();
    jusForYouProductListData.clear();
  }
}
