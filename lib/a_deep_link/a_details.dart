import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../main.dart';
import 'controller.dart';

class AProductDetailsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ADetailsController c = Get.put(ADetailsController());
    final arguments = Get.arguments ?? {};
    final id = arguments['id'] ?? "0";
    log("==============   Product Detailssssssssss = : $arguments=========== ===========");
    c.fetchProduct(argID: id);

    return Scaffold(
      appBar: AppBar(title: Text("Product Details")),
      body: Obx(
        () =>
            c.isLoading.isFalse
                ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(c.productData['image'] ?? "", height: 200, width: 300),
                      Text("Product ID: $id", style: TextStyle(fontSize: 18)),
                      SizedBox(height: 8),
                      Text(
                        "Name: ${c.productData['name'] ?? ""}",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Description:  ${c.productData['name']}",
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () => shareProduct(id),
                        icon: Icon(Icons.share),
                        label: Text("Share on WhatsApp"),
                      ),
                    ],
                  ),
                )
                : Center(child: CircularProgressIndicator()),
      ),
    );
  }

  void shareProduct(String productId) {
    final productUrl = 'https://dreampharma.classicitltd.com/product/$productId';
    final message = 'Check out this product: $productUrl';
    Share.share(message);
  }
}
