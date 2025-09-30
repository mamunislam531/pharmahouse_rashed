import 'package:pharmahouse/controller/ui/my_order.dart';
import 'package:pharmahouse/view/screen/my_order/widgets/widgets/card.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_oder_card_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderStatusScreen extends StatelessWidget {
  const OrderStatusScreen({super.key, required this.controller, required this.status});
  final MyOrderController controller;
  final String status;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => controller.isLoading.isTrue
            ? CustomOrderCardShimmer()
            : controller.allOrderListData.isNotEmpty
                ? ListView.builder(
                    itemCount: controller.allOrderListData.length,
                    itemBuilder: (context, index) {
                      final data = controller.allOrderListData[index];
                      return OrderCard(data: data, isStatus: status);
                    },
                  )
                : Center(child: CustomTextWidget(text: "No Order Found".tr)),
      ),
    );
  }
}
