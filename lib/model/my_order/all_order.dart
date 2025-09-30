class MyAllOrderModel {
  String? sId;
  String? invoiceId;
  String? orderStatus;
  String? pendingTime;
  num? subTotalAmount;
  num? shippingCost;
  num? discountAmount;
  num? grandTotalAmount;
  String? shippingLocation;
  String? customerId;
  String? customerPhone;
  String? customerName;
  String? paymentMethod;
  String? createdAt;
  String? updatedAt;

  MyAllOrderModel(
      {this.sId,
        this.invoiceId,
        this.orderStatus,
        this.pendingTime,
        this.subTotalAmount,
        this.shippingCost,
        this.discountAmount,
        this.grandTotalAmount,
        this.shippingLocation,
        this.customerId,
        this.customerPhone,
        this.customerName,
        this.paymentMethod,
        this.createdAt,
        this.updatedAt});

  MyAllOrderModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    invoiceId = json['invoice_id'];
    orderStatus = json['order_status'];
    pendingTime = json['pending_time'];
    subTotalAmount = json['sub_total_amount'];
    shippingCost = json['shipping_cost'];
    discountAmount = json['discount_amount'];
    grandTotalAmount = json['grand_total_amount'];
    shippingLocation = json['shipping_location'];
    customerId = json['customer_id'];
    customerPhone = json['customer_phone'];
    customerName = json['customer_name'];
    paymentMethod = json['payment_method'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

}
