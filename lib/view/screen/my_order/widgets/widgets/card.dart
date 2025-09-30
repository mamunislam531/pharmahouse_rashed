
import 'package:pharmahouse/model/my_order/all_order.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/screen/my_order_view/my_order_view.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.data, required this.isStatus});
  final MyAllOrderModel data;
  final String? isStatus;
  @override
  Widget build(BuildContext context) {
    DateTime dateTime = DateTime.parse(data.pendingTime ?? DateTime.now().toString()).toLocal();
    String formattedDate = DateFormat("d MMM yyyy h:mm a").format(dateTime);
    String nextDate = DateFormat("d MMM yyyy h:mm a").format(dateTime.add(Duration(days: 1)));
    return InkWell(
      onTap: () {
        Get.to(() => MyOrderView(), arguments: {"orderID": data.sId});
      },
      child: Card(
        margin: EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.black12)),
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                          text: "ORDER NO : ".tr,
                          style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.headlineMedium?.color!),
                        ),
                        TextSpan(
                          text: "${data.invoiceId}",
                          style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.headlineMedium?.color!),
                        ),
                      ])),
                      CustomTextWidget(
                        text: data.paymentMethod ?? "",
                        fontColor: Theme.of(context).textTheme.titleSmall!.color,
                        fontSize: 12,
                      ),
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                          text: "Order Amount : ".tr,
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: "$currencySymbol ${data.grandTotalAmount?.toStringAsFixed(2) ?? '0'}",
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ])),
                    ],
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Card(
                      color: isStatus == "Cancelled" ? AppColors.errorColor : Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: CustomTextWidget(
                          text: isStatus ?? "",
                          fontColor: Theme.of(context).textTheme.headlineSmall!.color,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Divider(height: 10, thickness: 1),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextWidget(
                          text: "Order Date".tr,
                          fontColor: Theme.of(context).textTheme.titleSmall!.color,
                          fontSize: 12,
                        ),
                        formattedDate.length > 18
                            ? Column(
                                children: [
                                  CustomTextWidget(text: "${formattedDate.substring(0, 11)}"),
                                  CustomTextWidget(text: "${formattedDate.substring(11, 19)}"),
                                ],
                              )
                            : CustomTextWidget(text: "${formattedDate}"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.timelapse_rounded, color: Theme.of(context).primaryColor),
                      CustomTextWidget(
                        text: "----------",
                        fontColor: Theme.of(context).primaryColor,
                      ),
                      Icon(Icons.send, color: Theme.of(context).primaryColor),
                    ],
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CustomTextWidget(
                          text: isStatus == "Pending"
                              ? "Estimated Date".tr
                              : isStatus == "Pending"
                                  ? "Estimated Date".tr
                                  : isStatus == "Cancelled"
                                      ? "Cancelled Date".tr
                                      : "Delivered Date".tr,
                          fontColor: Theme.of(context).textTheme.titleSmall!.color,
                          fontSize: 12,
                        ),
                        isStatus == "Pending"
                            ? CustomTextWidget(text: "${nextDate.substring(0, 11)}")
                            : CustomTextWidget(text: "${formattedDate.substring(0, 11)}"),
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
