import 'dart:convert';
import 'package:pharmahouse/utils/global_value.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../local_storage/local_storage.dart';

class CartStorageData {
  // Data Remove from Cart
  removeCartItem({required String productId}) async {
    String? cartData = await fetchCartData();
    List<Map<String, dynamic>> cartItems = [];
    if (cartData.isNotEmpty) {
      try {
        cartItems = List<Map<String, dynamic>>.from(jsonDecode(cartData)["cart_items"]);
      } catch (e) {
        print("Error decoding cart data: $e");
      }
    }
    int index = cartItems.indexWhere((item) => item["_id"] == productId);
    cartItems.removeAt(index);

    var cartItemsData = {"cart_items": cartItems};
    await LocalData().writeData(
      key: "cartProduct",
      value: jsonEncode(cartItemsData),
    );
    cartDataCount.value = cartItems.length;
  }

  // Data Save to Cart
  static Future<void> saveCartItem({required String productId, required int quantity, bool? isCartUpdate}) async {
    String? cartData = await fetchCartData();
    List<Map<String, dynamic>> cartItems = [];

    if (cartData.isNotEmpty) {
      try {
        cartItems = List<Map<String, dynamic>>.from(jsonDecode(cartData)["cart_items"]);
      } catch (e) {
        print("Error decoding cart data: $e");
      }
    }

    int index = cartItems.indexWhere((item) => item["_id"] == productId);
    if (index != -1) {
      if (isCartUpdate != true) {
        EasyLoading.showError("Already Added".tr);
      }
      cartItems[index]["cart_qty"] = quantity;
    } else {
      if (isCartUpdate != true) {
        EasyLoading.showSuccess("Added".tr);
      }
      cartItems.add({"_id": productId, "cart_qty": quantity});
    }
    cartDataCount.value = cartItems.length;
    var cartItemsData = {"cart_items": cartItems};
    await LocalData().writeData(
      key: "cartProduct",
      value: jsonEncode(cartItemsData),
    );
  }

  static Future<String> fetchCartData() async {
    var localData = await LocalData().readData(key: "cartProduct");
    if (localData.isNotEmpty) {
      cartDataCount.value = List<Map<String, dynamic>>.from(jsonDecode(localData)["cart_items"]).length;
    }
    return localData;
  }
}
