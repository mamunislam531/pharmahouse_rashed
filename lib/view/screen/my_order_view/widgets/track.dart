import 'dart:developer';

import 'package:pharmahouse/controller/ui/my_order_view.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:timelines_plus/timelines_plus.dart';

class TrackingTimeline extends StatelessWidget {
  final MyOrderDetailsController controller;
  TrackingTimeline({required this.controller, required this.orderTrackingIndex});
  final int orderTrackingIndex;

  @override
  Widget build(BuildContext context) {
    int trackingIndex = orderTrackingIndex;

    return Timeline.builder(
      itemCount: orderTrackingIndex,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final step = controller.steps[index];
        final bool isCompleted = index < trackingIndex;
        final bool isCanceled = trackingIndex == 4;
        log("==========trackingIndex : $trackingIndex==============");

        return TimelineTile(
          nodeAlign: TimelineNodeAlign.start,
          node: TimelineNode(
            indicator: DotIndicator(
              color: isCanceled ? AppColors.errorColor : (isCompleted ? Theme.of(context).primaryColor : Colors.grey),
              size: 25,
              child: buildIcon(index, isCompleted, isCanceled),
            ),
            startConnector: index == 0
                ? null
                : SolidLineConnector(
                    color: isCanceled
                        ? AppColors.errorColor
                        : isCompleted
                            ? Theme.of(context).primaryColor
                            : Colors.grey,
                  ),
            endConnector: index == trackingIndex - 1
                ? null
                : SolidLineConnector(
                    color: isCanceled
                        ? AppColors.errorColor
                        : isCompleted
                            ? Theme.of(context).primaryColor
                            : Colors.grey,
                  ),
          ),
          contents: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: step.title ?? "",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontColor: isCanceled
                      ? AppColors.errorColor
                      : isCompleted
                          ? Theme.of(context).primaryColor
                          : Colors.grey,
                ),
                if (step.time?.isNotEmpty ?? false)
                  CustomTextWidget(
                    text: step.time ?? "",
                    fontSize: 11,
                    maxLine: 2,
                    fontWeight: FontWeight.normal,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildIcon(int index, bool isCompleted, bool isCanceled) {
    if (isCanceled) {
      return const Icon(Icons.cancel, color: Colors.white, size: 20);
    }

    switch (index) {
      case 0:
        return const Icon(Icons.hourglass_empty, color: Colors.white, size: 20);
      case 1:
        return const Icon(Icons.delivery_dining, color: Colors.white, size: 20);
      case 2:
        return const Icon(Icons.check_circle, color: Colors.white, size: 20);
      case 3:
        return const Icon(Icons.cancel, color: Colors.white, size: 20);
      default:
        return const Icon(Icons.local_shipping_outlined, color: Colors.white, size: 20);
    }
  }
}
