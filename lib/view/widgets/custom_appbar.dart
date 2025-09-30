import 'package:pharmahouse/controller/ui/nav_bar.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screen/navigation/nav_bar.dart';

PreferredSizeWidget? CustomAppBar(
    {required BuildContext context, required controller, Function(String)? onChanged, Widget? leading, double? leadingWidth}) {
  return AppBar(
    backgroundColor: Theme.of(context).primaryColor,
    leading: leading ?? null,
    leadingWidth: leadingWidth,
    title: Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 40,
            child: Obx(
              () => TextField(
                cursorColor: Theme.of(context).primaryColor,
                cursorOpacityAnimates: true,
                // controller: controller.searchController,
                onChanged: onChanged,
                decoration: InputDecoration(
                  hintText: 'Search here'.tr,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  prefixIcon: Icon(Icons.search, color: Theme.of(context).primaryColor),
                  suffixIcon: controller.isSearching.value
                      ? IconButton(
                          onPressed: () {
                            controller.isSearching.value = false;
                            controller.searchController.text = "";
                          },
                          icon: Icon(Icons.close, color: Theme.of(context).primaryColor))
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 8),
        InkWell(
          onTap: () {
            Get.offAll(() => BottomNavigationBarView());
            Future.delayed(Duration(milliseconds: 100), () {
              BottomNavigationBarController navController = Get.find();
              navController.changeIndex(0);
            });
          },
          child: Badge(
            backgroundColor: AppColors.errorColor,
            label: Obx(
              () => CustomTextWidget(
                text: "${cartDataCount.value}",
                fontSize: 10,
                fontColor: Colors.white,
              ),
            ),
            child: Icon(
              Icons.shopping_cart,
              color: Theme.of(context).cardColor,
            ),
          ),
        ),
      ],
    ),
  );
}
