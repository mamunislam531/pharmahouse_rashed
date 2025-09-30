import 'package:pharmahouse/controller/ui/my_order_view.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/screen/my_order_view/widgets/product_card.dart';
import 'package:pharmahouse/view/screen/my_order_view/widgets/track.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrderView extends StatelessWidget {
  final MyOrderDetailsController controller = Get.put(MyOrderDetailsController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.myOrderData == null) {
          return Center(
            child: CustomTextWidget(
              text: "No order details available.".tr,
              fontColor: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          );
        }

        return SingleChildScrollView(
          child: Stack(
            children: [
              Image.asset('assets/images/bg.png', fit: BoxFit.cover),
              Positioned(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).cardColor),
                        ),
                      ),
                    ),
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
                          child: CircleAvatar(
                            radius: 35,
                            backgroundColor: Theme.of(context).primaryColor.withAlpha(50),
                            child: Image.asset(
                              'assets/images/box.png',
                              height: 50,
                              width: 50,
                              fit: BoxFit.contain,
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
                      padding: EdgeInsets.all(12),
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 20),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "ORDER NO : ".tr,
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: "${controller.myOrderData?.invoiceId ?? ""}",
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TrackingTimeline(
                            controller: controller,
                            orderTrackingIndex: controller.trackingIndex.value,
                          ),
                          SizedBox(height: 30),
                          _buildOrderDetails(context),
                          SizedBox(height: 10),
                          if (controller.myProduct.isNotEmpty)
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: controller.myProduct.length,
                              itemBuilder: (context, index) {
                                return MyOrderProductCard(
                                  product: controller.myProduct[index],
                                  controller: controller,
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // Order Details Widget
  Widget _buildOrderDetails(BuildContext context) {
    return Column(
      children: [
        OrderDetailRow(label: 'Paid By'.tr, value: controller.myOrderData?.paymentMethod ?? ""),
        Divider(height: 10, thickness: 1),
        OrderDetailRow(
          label: 'Subtotal'.tr,
          value:
              '${controller.myOrderData?.subTotalAmount?.toStringAsFixed(2) ?? "0.00"}$currencySymbol',
        ),
        Divider(height: 10, thickness: 1),
        OrderDetailRow(
          label: 'Discount'.tr,
          value:
              '${controller.myOrderData?.discountAmount?.toStringAsFixed(2) ?? "0.00"}$currencySymbol',
        ),
        Divider(height: 10, thickness: 1),
        OrderDetailRow(
          label: 'Shipping'.tr,
          value:
              '${controller.myOrderData?.shippingCost?.toStringAsFixed(2) ?? "0.00"}$currencySymbol',
        ),
        Divider(height: 10, thickness: 1),
        OrderDetailRow(
          label: 'Total Amount Paid'.tr,
          value:
              '${controller.myOrderData?.grandTotalAmount?.toStringAsFixed(2) ?? "0.00"}$currencySymbol',
          isBold: true,
        ),
      ],
    );
  }
}

// Order Detail Row Widget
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
