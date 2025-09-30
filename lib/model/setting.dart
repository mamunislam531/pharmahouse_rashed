class SettingModel {
  String? sId;
  String? logo;
  String? favicon;
  String? title;
  String? contact;
  String? email;
  String? address;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? aboutUs;
  String? privacyPolicy;
  String? refundPolicy;
  String? cancellationPolicy;
  String? shippingInfo;
  String? currencyCode;
  String? currencySymbol;

  SettingModel(
      {this.sId,
      this.logo,
      this.favicon,
      this.title,
      this.contact,
      this.email,
      this.address,
      this.createdAt,
      this.updatedAt,
      this.iV,
      this.aboutUs,
      this.privacyPolicy,
      this.refundPolicy,
      this.cancellationPolicy,
      this.shippingInfo,
      this.currencyCode,
      this.currencySymbol});

  SettingModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    logo = json['logo'];
    favicon = json['favicon'];
    title = json['title'];
    contact = json['contact'];
    email = json['email'];
    address = json['address'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    aboutUs = json['about_us'];
    privacyPolicy = json['privacy_policy'];
    refundPolicy = json['refund_policy'];
    cancellationPolicy = json['cancellation_policy'];
    shippingInfo = json['shipping_info'];
    currencyCode = json['currency_code'];
    currencySymbol = json['currency_symbol'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['logo'] = this.logo;
    data['favicon'] = this.favicon;
    data['title'] = this.title;
    data['contact'] = this.contact;
    data['email'] = this.email;
    data['address'] = this.address;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['about_us'] = this.aboutUs;
    data['privacy_policy'] = this.privacyPolicy;
    data['refund_policy'] = this.refundPolicy;
    data['cancellation_policy'] = this.cancellationPolicy;
    data['shipping_info'] = this.shippingInfo;
    data['currency_code'] = this.currencyCode;
    data['currency_symbol'] = this.currencySymbol;
    return data;
  }
}
