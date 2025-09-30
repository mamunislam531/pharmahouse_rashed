import 'dart:developer';

import 'package:pharmahouse/controller/api/category/category.dart';
import 'package:pharmahouse/controller/api/category/company.dart';
import 'package:pharmahouse/model/category.dart';
import 'package:pharmahouse/model/company.dart';
import 'package:pharmahouse/utils/common_function/internet_connection_checker.dart';
import 'package:get/get.dart';

import '../../model/welcome.dart';
import '../../utils/common_function/common_snackbar_message.dart';
import '../api/common.dart';

class CommonController extends GetxController {
  var isLoading = false.obs;

  RxList<CategoryModel> categoriesListData = <CategoryModel>[].obs;
  RxList<CompanyModel> companyListData = <CompanyModel>[].obs;
  RxList<WelcomeModel> welcomeListData = <WelcomeModel>[].obs;
  RxString welcomeFast = "".obs;
  RxString welcomeSecond = "".obs;
  RxString welcomeThird = "".obs;
  RxString authScreen = "".obs;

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
    // getWelcomeData();
    getCategoryData();
    getCompanyData();
  }

  Future<void> getCategoryData() async {
    isLoading.value = true;
    categoriesListData.value = await CategoryService.service();
    log("======categoriesListData : ${categoriesListData.length}============");
    isLoading.value = false;
  }

  Future<void> getCompanyData() async {
    isLoading.value = true;
    companyListData.value = await CompanyService.service();
    log("======companyListData : ${companyListData.length}============");
    isLoading.value = false;
  }

  Future<void> getWelcomeData() async {
    welcomeListData.value = await CommonService.welcomeService();

    welcomeFast.value = welcomeListData.first.welcomeScreenOne ?? '';

    welcomeSecond.value = welcomeListData.first.welcomeScreenTwo ?? '';
    welcomeThird.value = welcomeListData.first.welcomeScreenThree ?? '';
    authScreen.value = welcomeListData.first.loginScreen ?? '';
  }
}
