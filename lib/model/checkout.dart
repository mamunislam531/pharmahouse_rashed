class CheckoutModel {
  String? id;
  num? orderPrice;
  num? discountPrice;
  num? totalPrice;
  num? shippingPrice;
 
  String? paymentMethod;
  List<Product>? product;

  CheckoutModel(
      {this.id,
      this.orderPrice,
      this.discountPrice,
      this.totalPrice,
      this.shippingPrice,
   
      this.paymentMethod,
      this.product});

  CheckoutModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderPrice = json['order_price'];
    discountPrice = json['discount_price'];
    totalPrice = json['total_price'];
    shippingPrice = json['shipping_price'];
   
    paymentMethod = json['payment_method'];
    paymentMethod = json['payment_method'];
    if (json['product'] != null) {
      product = <Product>[];
      json['product'].forEach((v) {
        product!.add(new Product.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['order_price'] = this.orderPrice;
    data['discount_price'] = this.discountPrice;
    data['total_price'] = this.totalPrice;
    data['shipping_price'] = this.shippingPrice;
   
    data['payment_method'] = this.paymentMethod;
    if (this.product != null) {
      data['product'] = this.product!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Product {
  String? medicineId;
  String? image;
  String? medicineName;
  String? brand;
  num? salePrice;
  int? quantity;

  Product(
      {this.medicineId,
      this.image,
      this.medicineName,
      this.brand,
      this.quantity,
      this.salePrice});

  Product.fromJson(Map<String, dynamic> json) {
    medicineId = json['medicine_id'];
    image = json['image'];
    medicineName = json['medicine_name'];
    brand = json['brand'];
    quantity = json['quantity'];
    salePrice = json['sale_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['medicine_id'] = this.medicineId;
    data['image'] = this.image;
    data['medicine_name'] = this.medicineName;
    data['brand'] = this.brand;
    data['quantity'] = this.quantity;
    data['sale_price'] = this.salePrice;
    return data;
  }
}
