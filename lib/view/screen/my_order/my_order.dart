import 'package:pharmahouse/controller/ui/my_order.dart';
import 'package:pharmahouse/view/screen/my_order/widgets/order_list.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrderPage extends StatelessWidget {
  final MyOrderController controller = Get.put(MyOrderController());

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).primaryColor,
          leadingWidth: 10,
          title: CustomTextWidget(
            text: 'My Order'.tr,
            fontSize: 20,
            fontColor: Theme.of(context).cardColor,
            fontWeight: FontWeight.bold,
          ),
          centerTitle: false,
          bottom: TabBar(
            indicatorColor: Theme.of(context).primaryColor,
            indicatorWeight: 5,
            labelPadding: const EdgeInsets.only(bottom: 10),
            onTap: (v) {
              switch (v) {
                case 0:
                  controller.trackingIndex.value = 1;
                  controller.internetCheck(status: 'pending');
                  break;
                case 1:
                  controller.trackingIndex.value = 2;
                  controller.internetCheck(status: 'processing');
                  break;
                case 2:
                  controller.trackingIndex.value = 3;
                  controller.internetCheck(status: 'delivered');
                  break;
                default:
                  controller.trackingIndex.value = 4;
                  controller.internetCheck(status: 'cancel');
                  break;
              }
            },
            tabs: [
              _buildCustomTextWidget(context: context, title: "Pending"),
              _buildCustomTextWidget(context: context, title: "OnGoing"),
              _buildCustomTextWidget(context: context, title: "Delivered"),
              _buildCustomTextWidget(context: context, title: "Cancelled"),
            ],
          ),
        ),
        body: TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: [
            OrderStatusScreen(controller: controller, status: 'Pending'),
            OrderStatusScreen(controller: controller, status: 'OnGoing'),
            OrderStatusScreen(controller: controller, status: 'Delivered'),
            OrderStatusScreen(controller: controller, status: 'Cancelled'),
          ],
        ),
      ),
    );
  }

  CustomTextWidget _buildCustomTextWidget({required BuildContext context, required String title}) => CustomTextWidget(
        text: title.tr,
        fontSize: 16,
        fontColor: Theme.of(context).cardColor,
        fontWeight: FontWeight.bold,
      );
}
