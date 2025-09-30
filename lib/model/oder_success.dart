class OrderSuccessModel {
  String? id;
  String? invoice;
  num? orderPrice;
  num? discountPrice;
  num? shippingPrice;
  String? paymentMethod;
  num? totalPrice;

  OrderSuccessModel(
      {this.id,
      this.invoice,
      this.orderPrice,
      this.discountPrice,
      this.shippingPrice,
      this.paymentMethod,
      this.totalPrice});

  OrderSuccessModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoice = json['invoice'];
    orderPrice = json['order_price'];
    discountPrice = json['discount_price'];
    shippingPrice = json['shipping_price'];
    paymentMethod = json['payment_method'];
    totalPrice = json['total_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['invoice'] = this.invoice;
    data['order_price'] = this.orderPrice;
    data['discount_price'] = this.discountPrice;
    data['shipping_price'] = this.shippingPrice;
    data['payment_method'] = this.paymentMethod;
    data['total_price'] = this.totalPrice;
    return data;
  }
}
