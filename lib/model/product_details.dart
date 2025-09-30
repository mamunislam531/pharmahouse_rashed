class ProductDetailsModel {
  String? sId;
  String? productName;
  String? productSlug;
  String? productStatus;
  CategoryId? categoryId;
  CompanyId? companyId;
  String? brandId;
  String? description;
  String? mainImage;
  String? mainImageKey;
  List<OtherImages>? otherImages;
  num? productPrice;
  num? productDiscountPrice;
  num? productQuantity;
  String? productUnit;
  bool? productOffer;

  ProductDetailsModel(
      {this.sId,
      this.productName,
      this.productSlug,
      this.productStatus,
      this.categoryId,
      this.companyId,
      this.brandId,
      this.description,
      this.mainImage,
      this.mainImageKey,
      this.otherImages,
      this.productPrice,
      this.productDiscountPrice,
      this.productQuantity,
      this.productUnit,
      this.productOffer});

  ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    productName = json['product_name'];
    productSlug = json['product_slug'];
    productStatus = json['product_status'];
    categoryId = json['category_id'] != null ? new CategoryId.fromJson(json['category_id']) : null;
    companyId = json['company_id'] != null ? new CompanyId.fromJson(json['company_id']) : null;
    brandId = json['brand_id'];
    description = json['description'];
    mainImage = json['main_image'];
    mainImageKey = json['main_image_key'];
    if (json['other_images'] != null) {
      otherImages = <OtherImages>[];
      json['other_images'].forEach((v) {
        otherImages!.add(new OtherImages.fromJson(v));
      });
    }
    productPrice = json['product_price'];
    productDiscountPrice = json['product_discount_price'];
    productQuantity = json['product_quantity'];
    productUnit = json['product_unit'];
    productOffer = json['product_offer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['product_name'] = this.productName;
    data['product_slug'] = this.productSlug;
    data['product_status'] = this.productStatus;
    if (this.categoryId != null) {
      data['category_id'] = this.categoryId!.toJson();
    }
    if (this.companyId != null) {
      data['company_id'] = this.companyId!.toJson();
    }
    data['brand_id'] = this.brandId;
    data['description'] = this.description;
    data['main_image'] = this.mainImage;
    data['main_image_key'] = this.mainImageKey;
    if (this.otherImages != null) {
      data['other_images'] = this.otherImages!.map((v) => v.toJson()).toList();
    }
    data['product_price'] = this.productPrice;
    data['product_discount_price'] = this.productDiscountPrice;
    data['product_quantity'] = this.productQuantity;
    data['product_unit'] = this.productUnit;
    data['product_offer'] = this.productOffer;
    return data;
  }
}

class CategoryId {
  String? categoryName;

  CategoryId({this.categoryName});

  CategoryId.fromJson(Map<String, dynamic> json) {
    categoryName = json['category_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_name'] = this.categoryName;
    return data;
  }
}

class CompanyId {
  String? companyName;

  CompanyId({this.companyName});

  CompanyId.fromJson(Map<String, dynamic> json) {
    companyName = json['company_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['company_name'] = this.companyName;
    return data;
  }
}

class OtherImages {
  String? otherImage;
  String? sId;

  OtherImages({this.otherImage, this.sId});

  OtherImages.fromJson(Map<String, dynamic> json) {
    otherImage = json['other_image'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['other_image'] = this.otherImage;
    data['_id'] = this.sId;
    return data;
  }
}
