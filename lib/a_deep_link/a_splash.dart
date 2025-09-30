import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'a_route.dart';

class ASplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () {
      Get.offNamed(AAppRoutes.home);
    });

    return Scaffold(
      body: Center(
        child: Text(
          "Welcome to Product App",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
