import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'a_route.dart';

class AHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Get.toNamed(AAppRoutes.productList),
          child: Text("See Products"),
        ),
      ),
    );
  }
}
