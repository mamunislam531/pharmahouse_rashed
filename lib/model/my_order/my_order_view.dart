class MyOrderDetailsModel {
  String? sId;
  String? invoiceId;
  String? orderStatus;
  String? pendingTime;
  num? subTotalAmount;
  num? shippingCost;
  num? discountAmount;
  num? grandTotalAmount;
  String? paymentMethod;
  List<OrderProducts>? orderProducts;

  MyOrderDetailsModel(
      {this.sId,
      this.invoiceId,
      this.orderStatus,
      this.pendingTime,
      this.subTotalAmount,
      this.shippingCost,
      this.discountAmount,
      this.grandTotalAmount,
      this.paymentMethod,
      this.orderProducts});

  MyOrderDetailsModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    invoiceId = json['invoice_id'];
    orderStatus = json['order_status'];
    pendingTime = json['pending_time'];
    subTotalAmount = json['sub_total_amount'];
    shippingCost = json['shipping_cost'];
    discountAmount = json['discount_amount'];
    grandTotalAmount = json['grand_total_amount'];
    paymentMethod = json['payment_method'];
    if (json['order_products'] != null) {
      orderProducts = <OrderProducts>[];
      json['order_products'].forEach((v) {
        orderProducts!.add(new OrderProducts.fromJson(v));
      });
    }
  }
}

class OrderProducts {
  ProductId? productId;
  num? productQuantity;
  num? productPrice;
  num? productMainPrice;
  num? productBuyingPrice;
  String? sId;

  OrderProducts({this.productId, this.productQuantity, this.productPrice, this.productMainPrice, this.productBuyingPrice, this.sId});

  OrderProducts.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'] != null ? new ProductId.fromJson(json['product_id']) : null;
    productQuantity = json['product_quantity'];
    productPrice = json['product_price'];
    productMainPrice = json['product_main_price'];
    productBuyingPrice = json['product_buying_price'];
    sId = json['_id'];
  }
}

class ProductId {
  String? sId;
  String? productName;
  CategoryId? categoryId;
  CompanyId? companyId;
  String? mainImage;
  String? productUnit;

  ProductId({this.sId, this.productName, this.categoryId, this.companyId, this.mainImage, this.productUnit});

  ProductId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    productName = json['product_name'];
    categoryId = json['category_id'] != null ? new CategoryId.fromJson(json['category_id']) : null;
    companyId = json['company_id'] != null ? new CompanyId.fromJson(json['company_id']) : null;
    mainImage = json['main_image'];
    productUnit = json['product_unit'];
  }
}

class CategoryId {
  String? sId;
  String? categoryName;

  CategoryId({this.sId, this.categoryName});

  CategoryId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    categoryName = json['category_name'];
  }
}

class CompanyId {
  String? sId;
  String? companyName;

  CompanyId({this.sId, this.companyName});

  CompanyId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    companyName = json['company_name'];
  }
}
