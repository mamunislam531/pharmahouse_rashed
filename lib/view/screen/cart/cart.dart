import 'package:pharmahouse/controller/ui/cart.dart';
import 'package:pharmahouse/controller/ui/nav_bar.dart';
import 'package:pharmahouse/view/screen/cart/widgets/product_card.dart';
import 'package:pharmahouse/view/screen/checkout/checkout.dart';
import 'package:pharmahouse/view/screen/navigation/nav_bar.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_product_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartView extends StatelessWidget {
  CartView({super.key});
  final CartProductListController controller = Get.put(CartProductListController());

  @override
  Widget build(BuildContext context) {
    controller.getData();
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Your Cart'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 16,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(
          () => controller.isLoading.isTrue
              ? CustomProductCardShimmer()
              : controller.productListData.isEmpty
                  ? Center(
                      child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/no_cart.png",
                          height: 200,
                          width: 200,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: [
                            CustomTextWidget(text: "Empty Cart".tr, fontSize: 17, fontColor: Colors.black38),
                            TextButton(
                              onPressed: () {
                                BottomNavigationBarController navController = Get.find();
                                navController.changeIndex(1);
                                Get.to(() => BottomNavigationBarView());
                              },
                              child: CustomTextWidget(
                                fontSize: 17,
                                text: "+ Add more".tr,
                                fontColor: Theme.of(context).primaryColor,
                              ),
                            )
                          ],
                        )
                      ],
                    ))
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(
                                () =>
                                RichText(
                                          text: TextSpan(children: [
                                        TextSpan(
                                          text: "${controller.productListData.length} ",
                                          style: TextStyle(color: Theme.of(context).primaryColor, fontSize: 12, fontWeight: FontWeight.bold),
                                        ),
                                        TextSpan(
                                          text: 'Items in your card'.tr,
                                          style: TextStyle(color: Theme.of(context).primaryColor, fontSize: 12, fontWeight: FontWeight.bold),
                                        ),
                                      ])),
                                
                                
                                
                                
                                
                              ),
                              TextButton(
                                onPressed: () {
                                  BottomNavigationBarController navController = Get.find();
                                  navController.changeIndex(1);
                                  Get.to(() => BottomNavigationBarView());
                                },
                                child: CustomTextWidget(
                                  text: "+ Add more".tr,
                                  fontColor: Theme.of(context).primaryColor,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 8),
                          controller.productListData.isEmpty
                              ? SizedBox()
                              : ListView.builder(
                                  shrinkWrap: true,
                                  primary: false,
                                  itemCount: controller.productListData.length,
                                  itemBuilder: (context, index) {
                                    return CartProductCard(
                                      index: index,
                                      controller: controller,
                                      product: controller.productListData[index],
                                    );
                                  },
                                ),
                          SizedBox(height: 65),
                        ],
                      ),
                    ),
        ),
      ),
      bottomNavigationBar: Obx(
        () => controller.productListData.isEmpty
            ? SizedBox()
            : Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 125,
                  child: Column(
                    children: [
                      CustomButtonWidget(
                        buttonName: "Place Order".tr,
                        textColor: Theme.of(context).cardColor,
                        onTap: () {
                          Get.to(() => CheckoutView());
                        },
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget myRow({required BuildContext context, required String title, required String value, int? maxLine}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            child: CustomTextWidget(
          text: title,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          fontColor: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(250),
        )),
        Expanded(
          flex: 2,
          child: CustomTextWidget(
            text: value,
            maxLine: maxLine ?? 1,
            fontSize: 13,
            textAlign: TextAlign.end,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
