import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../main.dart';
import 'a_route.dart';

class AProductListPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      "id": "P001",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHGWGVPxwEh2yk5_qiABmhAb2t4YEe0x3KJCOgs0CmqEnUBNKEDbFWWuQWbw_U_H46YXA&usqp=CAU",
      "name": "Wireless Bluetooth Headphones",
      "price": 49.99,
      "slug": "wireless-bluetooth-headphones",
    },
    {
      "id": "P002",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7D_ef3fha9Tk3t4_HHm6JFLZUfopeJK11CA&s",
      "name": "Smartwatch with Heart Rate Monitor",
      "price": 129.00,
      "slug": "smartwatch-heart-rate-monitor",
    },
    {
      "id": "P003",
      "image":
          "https://digitalshopbd.com/public/uploads/all/8HnEIggRQOHL6RXKsSQJO7mnZsuVMeE4SZjWZXkQ.jpg",
      "name": "Portable USB-C SSD 1TB",
      "price": 99.50,
      "slug": "portable-usb-c-ssd-1tb",
    },
    {
      "id": "P004",
      "image": "https://www.smmbdstore.com/wp-content/uploads/2024/05/B-10-Black-2.jpg",
      "name": "Ergonomic Office Chair",
      "price": 249.99,
      "slug": "ergonomic-office-chair",
    },
    {
      "id": "P005",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-VD-7Mkcn3MeHE3TWB1G3Nh88ujV3uHtmtw&s",
      "name": "Stainless Steel Water Bottle 750ml",
      "price": 15.75,
      "slug": "stainless-steel-water-bottle-750ml",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product List")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (_, index) {
          final product = products[index];
          return ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage(product['image'])),
            title: Text("${product['name']} - ${product['name']}"),
            subtitle: Text("price : ${product['price']}   -- slug: ${product['slug']}"),
            onTap: () {
              log(
                "=========   Product Listtttttttttttttt ==========product['id']  :${product['id']}==============",
              );
              Get.toNamed(AAppRoutes.productDetailsPattern, arguments: {"id": "${product['id']}"});
            },
          );
        },
      ),
    );
  }
}
