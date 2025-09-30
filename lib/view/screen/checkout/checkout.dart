import 'package:pharmahouse/controller/ui/checkout.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/screen/address/add_address/add_address.dart';
import 'package:pharmahouse/view/screen/checkout/widgets/product_card.dart';
import 'package:pharmahouse/view/widgets/custom_button.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutView extends StatelessWidget {
  CheckoutView({super.key});
  final CheckoutController controller = Get.put(CheckoutController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).cardColor),
          onPressed: () {
            Get.back();
          },
        ),
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Checkout'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 20,
        ),
      ),
      body: Obx(
        () => controller.isLoading.isTrue
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 8,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined),
                          CustomTextWidget(
                            text: "Shipping Address".tr,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ],
                      ),
                      Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Obx(
                            () => controller.shippingData.isNotEmpty
                                ? Card(
                                    child: Container(
                                      padding: const EdgeInsets.all(2.0),
                                      width: MediaQuery.of(context).size.width,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(10),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          spacing: 4,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                CustomTextWidget(
                                                  text: "Shipping Information".tr,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w500,
                                                  fontColor: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(230),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                buildShippingRow(context: context, title: "Name".tr, text: controller.shippingData['name']),
                                                buildShippingRow(context: context, title: "Phone".tr, text: controller.shippingData['phone']),
                                                buildShippingRow(context: context, title: "Address".tr, text: controller.shippingData['address']),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                : Center(
                                    child: Card(
                                      child: SizedBox(
                                        width: MediaQuery.sizeOf(context).width,
                                        child: Padding(
                                          padding: EdgeInsets.only(bottom: 10),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                'assets/images/location.png',
                                                height: 150,
                                                width: 150,
                                                fit: BoxFit.fill,
                                              ),
                                              CustomTextWidget(
                                                text: "Add Shipping Address".tr,
                                                fontSize: 16,
                                                fontWeight: FontWeight.normal,
                                                fontColor: Theme.of(context).textTheme.titleSmall!.color!,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: InkWell(
                              onTap: () {
                                Get.to(() => AddAddressView())!.then((v) => controller.getShippingInfo());
                              },
                              child: Icon(
                                Icons.edit_square,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(),
                      Row(
                        children: [
                          Icon(Icons.list_alt_outlined),
                          CustomTextWidget(
                            text: "Order Summary".tr,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ],
                      ),
                      Card(
                        child: Container(
                          padding: const EdgeInsets.all(2.0),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(10),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                myRow(
                                    context: context,
                                    title: "Payment Method".tr,
                                    value: "${controller.checkoutData?.paymentMethod ?? "Cash On Delivery"}"),
                                myRow(context: context, title: "MRP Order Total".tr, value: "${controller.mrpTotal.toStringAsFixed(2)} $currency"),
                                myRow(
                                    context: context,
                                    title: "Discount Total".tr,
                                    value: "- ${(controller.mrpTotal.value - controller.paymentTotal.value).toStringAsFixed(2)} $currency"),
                                myRow(
                                    context: context,
                                    title: "Shipping Total".tr,
                                    value: controller.shippingCharge.value == 0.00
                                        ? "Free"
                                        : "+ ${controller.shippingCharge.value.toStringAsFixed(2)} $currency"),
                                Divider(),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: CustomTextWidget(
                                        text: "Total Payable".tr,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: CustomTextWidget(
                                        text: "${(controller.paymentTotal.value + controller.shippingCharge.value).toStringAsFixed(2)} $currency",
                                        fontSize: 14,
                                        textAlign: TextAlign.end,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(),
                      Row(
                        children: [
                          Icon(Icons.shopping_cart_checkout),
                          CustomTextWidget(
                            text: "Order Product".tr,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ],
                      ),
                      Obx(
                        () => controller.isLoading.isTrue
                            ? const Center(child: CircularProgressIndicator())
                            : ListView.builder(
                                shrinkWrap: true,
                                primary: false,
                                itemCount: controller.productData.length,
                                itemBuilder: (context, index) {
                                  return CheckoutProductCard(
                                    controller: controller,
                                    product: controller.productData[index],
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
      bottomNavigationBar: Obx(
        () => controller.productData.isNotEmpty
            ? SizedBox(
                height: 70,
                child: CustomButtonWidget(
                    buttonName: "Confirm".tr,
                    onTap: () async {
                      bool status = await controller.checkUserData();
                      if (status) {
                        showConfirmationDialog(context);
                      }
                    },
                    textColor: Theme.of(context).cardColor),
              )
            : Container(height: 1),
      ),
    );
  }

  Row buildShippingRow({required BuildContext context, required String title, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: CustomTextWidget(
            text: title,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            fontColor: Theme.of(context).textTheme.titleSmall!.color!,
          ),
        ),
        Expanded(
          child: CustomTextWidget(
            text: ":",
            fontSize: 13,
            fontWeight: FontWeight.w500,
            fontColor: Theme.of(context).textTheme.titleSmall!.color!,
          ),
        ),
        Expanded(
          flex: 10,
          child: CustomTextWidget(
            text: text,
            maxLine: 4,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            fontColor: Theme.of(context).textTheme.titleSmall!.color!,
          ),
        ),
      ],
    );
  }

  Widget myRow({required BuildContext context, required String title, required String value, int? maxLine}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 2,
            child: CustomTextWidget(
              text: title,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              fontColor: Theme.of(context).textTheme.titleSmall!.color!,
            )),
        Expanded(
          flex: 3,
          child: CustomTextWidget(
            text: value,
            maxLine: maxLine ?? 1,
            fontSize: 13,
            textAlign: TextAlign.end,
            fontWeight: FontWeight.w500,
            fontColor: Theme.of(context).textTheme.titleSmall!.color!,
          ),
        ),
      ],
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              insetPadding: const EdgeInsets.all(8),
              child: Container(
                width: constraints.maxWidth,
                padding: const EdgeInsets.all(10),
                child: Column(
                  spacing: 16,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 64,
                      backgroundColor: Theme.of(context).primaryColor.withAlpha(20),
                      child: Icon(
                        Icons.check_circle_outline,
                        color: Theme.of(context).primaryColor,
                        size: 64,
                      ),
                    ),
                    CustomTextWidget(
                      text: 'Confirm Order'.tr,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        CustomTextWidget(
                          maxLine: 2,
                          text: 'Are you sure you want to confirm the order.'.tr,
                          fontSize: 13,
                          fontColor: Theme.of(context).textTheme.titleMedium?.color,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomButtonWidget(
                          width: MediaQuery.of(context).size.width / 3.5,
                          textColor: Theme.of(context).primaryColor,
                          buttonColor: Theme.of(context).scaffoldBackgroundColor,
                          buttonName: 'Cancel'.tr,
                          onTap: () {
                            Get.back();
                          },
                        ),
                        CustomButtonWidget(
                          width: MediaQuery.of(context).size.width / 3.5,
                          textColor: Theme.of(context).cardTheme.color,
                          buttonName: 'Confirm'.tr,
                          onTap: () {
                            controller.orderSubmitFun();
                            Get.back();
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
