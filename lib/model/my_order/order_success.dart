class OrderSuccess {
  String? invoiceId;
  num? subTotalAmount;
  num? discountAmount;
  num? shippingCost;
  num? grandTotalAmount;

  OrderSuccess(
      {this.invoiceId,
      this.subTotalAmount,
      this.discountAmount,
      this.shippingCost,
      this.grandTotalAmount});

  OrderSuccess.fromJson(Map<String, dynamic> json) {
    invoiceId = json['invoice_id'];
    subTotalAmount = json['sub_total_amount'];
    discountAmount = json['discount_amount'];
    shippingCost = json['shipping_cost'];
    grandTotalAmount = json['grand_total_amount'];
  }

  
}
