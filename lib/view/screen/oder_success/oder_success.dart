import 'package:pharmahouse/controller/ui/oder_success.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/screen/navigation/nav_bar.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderSuccessPage extends StatelessWidget {
  final OrderSuccessController controller = Get.put(OrderSuccessController());

  @override
  Widget build(BuildContext context) {
    controller.getArgumentData();
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(() => BottomNavigationBarView());
        return false;
      },
      child: Scaffold(
        body: Obx(
          () =>
              controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : Column(
                    children: [
                      Stack(
                        children: [
                          Image.asset('assets/images/bg.png', fit: BoxFit.cover),
                          Positioned(
                            child: Column(
                              children: [
                                SizedBox(height: 50),
                                Container(
                                  height: 100,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage('assets/images/bg.png'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Center(
                                    child: CircleAvatar(
                                      radius: 40, // Adjusted for better alignment
                                      backgroundColor: Colors.white,
                                      child: Center(
                                        child: Icon(
                                          Icons.check_circle_outline_rounded,
                                          size: 80,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(height: 20),
                                        CustomTextWidget(
                                          text: 'Congratulation'.tr,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        SizedBox(height: 10),
                                        CustomTextWidget(
                                          text:
                                              "Thank you for ordering from \"Dream Pharma\"\n You can see all orders in the \"My Orders\" section."
                                                  .tr,
                                          maxLine: 2,
                                          textAlign: TextAlign.center,
                                          fontColor: Theme.of(context).textTheme.titleSmall!.color,
                                          fontSize: 12,
                                        ),
                                        SizedBox(height: 10),
                                        CustomTextWidget(
                                          text:
                                              "-----------------------------------------------------------------",
                                          fontColor: Theme.of(context).textTheme.titleSmall!.color,
                                        ),
                                        SizedBox(height: 10),
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: "ORDER ID : ".tr,
                                                style: TextStyle(
                                                  color: Theme.of(context).primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "${controller.orderData.value?.invoiceId ?? ""}",
                                                style: TextStyle(
                                                  color: Theme.of(context).primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 20),
                                        OrderDetailRow(
                                          label: 'Paid By'.tr,
                                          value: "Cash On Delivery",
                                        ),
                                        Divider(height: 10, thickness: 1),
                                        OrderDetailRow(
                                          label: 'Subtotal'.tr,
                                          value:
                                              '${controller.orderData.value?.subTotalAmount?.toStringAsFixed(2) ?? ""} $currencySymbol',
                                        ),
                                        Divider(height: 10, thickness: 1),
                                        OrderDetailRow(
                                          label: 'Discount'.tr,
                                          value:
                                              '${controller.orderData.value?.discountAmount?.toStringAsFixed(2) ?? ""} $currencySymbol',
                                        ),
                                        Divider(height: 10, thickness: 1),
                                        OrderDetailRow(
                                          label: 'Shipping'.tr,
                                          value:
                                              '${controller.orderData.value?.shippingCost?.toStringAsFixed(2) ?? ""} $currencySymbol',
                                        ),
                                        Divider(height: 10, thickness: 1),
                                        OrderDetailRow(
                                          label: 'Total amount paid'.tr,
                                          value:
                                              '${controller.orderData.value?.grandTotalAmount?.toStringAsFixed(2) ?? ""} $currencySymbol',
                                          isBold: true,
                                        ),
                                        SizedBox(height: 50),
                                        Center(
                                          child: GestureDetector(
                                            onTap: () {
                                              cartDataCount.value = 0;
                                              Get.offAll(() => BottomNavigationBarView());
                                            },
                                            child: CustomTextWidget(
                                              text: 'Back to home'.tr,
                                              fontColor: Theme.of(context).primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 120),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
        ),
      ),
    );
  }
}

class OrderDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  OrderDetailRow({required this.label, required this.value, this.isBold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomTextWidget(text: label, fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          CustomTextWidget(text: value, fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
        ],
      ),
    );
  }
}
