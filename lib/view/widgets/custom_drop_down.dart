
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.context,
    required this.label,
    this.value,
    required this.items,
    required this.onChanged,
    this.borderColor,
    required this.title,
    this.validatorIcon,
  });

  final BuildContext context;
  final String label;
  final String title;
  final RxMap<String, dynamic>? value;
  final RxList<Map<String, dynamic>> items;
  final ValueChanged<Map<String, dynamic>?> onChanged;
  final Color? borderColor;
  final bool? validatorIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomTextWidget(
              text: title,
              fontWeight: FontWeight.w400,
              fontColor: Theme.of(context).textTheme.headlineMedium?.color,
            ),
            validatorIcon == true
                ? CustomTextWidget(
                    text: "*",
                    fontColor: AppColors.errorColor,
                    fontSize: 16,
                  )
                : Container(),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: borderColor ?? Theme.of(context).textTheme.headlineMedium!.color!.withOpacity(.5),
            ),
          ),
          child: Obx(() {
            return DropdownButton<Map<String, dynamic>>(
              padding: const EdgeInsets.only(left: 10),
              elevation: 8,
              borderRadius: BorderRadius.circular(10),
              isExpanded: true,
              hint: CustomTextWidget(
                text: label,
                fontSize: 14,
                fontColor: items.isEmpty
                    ? Theme.of(context).textTheme.headlineMedium!.color!.withOpacity(.5)
                    : Theme.of(context).textTheme.headlineMedium!.color!,
              ),
              //value: value.isNotEmpty ? value : null,
              iconDisabledColor: Theme.of(context).textTheme.headlineMedium?.color,
              iconEnabledColor: Theme.of(context).textTheme.headlineMedium?.color,
              focusColor: Colors.white,
              dropdownColor: Theme.of(context).cardColor,
              underline: const SizedBox(),
              onChanged: onChanged,
              items: items.isEmpty
                  ? [
                      DropdownMenuItem<Map<String, dynamic>>(
                        value: {},
                        child: CustomTextWidget(
                          text: "No items available".tr,
                          fontColor: Theme.of(context).textTheme.headlineMedium?.color!,
                        ),
                      )
                    ]
                  : items.map((item) {
                      return DropdownMenuItem<Map<String, dynamic>>(
                        value: item,
                        child: CustomTextWidget(
                          text: item['name'],
                          fontColor: Theme.of(context).textTheme.headlineMedium?.color!,
                        ),
                      );
                    }).toList(),
            );
          }),
        ),
      ],
    );
  }
}