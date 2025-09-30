class CartProductListModel {
  String? sId;
  String? productName;
  String? productSlug;
  String? productStatus;
  CategoryId? categoryId;
  BrandId? brandId;
  String? mainImage;
  num? productPrice;
  num? productBuyingPrice;
  num? productDiscountPrice;
  num? productQuantity;
  String? productUnit;
  bool? productOffer;
  int? cartQty;

  CartProductListModel(
      {this.sId,
        this.productName,
        this.productSlug,
        this.productStatus,
        this.categoryId,
        this.brandId,
        this.mainImage,
        this.productPrice,
        this.productBuyingPrice,
        this.productDiscountPrice,
        this.productQuantity,
        this.productUnit,
        this.productOffer,
        this.cartQty});

  CartProductListModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    productName = json['product_name'];
    productSlug = json['product_slug'];
    productStatus = json['product_status'];
    categoryId = json['category_id'] != null
        ? new CategoryId.fromJson(json['category_id'])
        : null;
    brandId = json['brand_id'] != null
        ? new BrandId.fromJson(json['brand_id'])
        : null;
    mainImage = json['main_image'];
    productPrice = json['product_price'];
    productBuyingPrice = json['product_buying_price'];
    productDiscountPrice = json['product_discount_price'];
    productQuantity = json['product_quantity'];
    productUnit = json['product_unit'];
    productOffer = json['product_offer'];
    cartQty = json['cart_qty'];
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
    if (this.brandId != null) {
      data['brand_id'] = this.brandId!.toJson();
    }
    data['main_image'] = this.mainImage;
    data['product_price'] = this.productPrice;
    data['product_buying_price'] = this.productBuyingPrice;
    data['product_discount_price'] = this.productDiscountPrice;
    data['product_quantity'] = this.productQuantity;
    data['product_unit'] = this.productUnit;
    data['product_offer'] = this.productOffer;
    data['cart_qty'] = this.cartQty;
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['category_name'] = this.categoryName;
    return data;
  }
}

class BrandId {
  String? sId;
  String? brandName;

  BrandId({this.sId, this.brandName});

  BrandId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    brandName = json['brand_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['brand_name'] = this.brandName;
    return data;
  }
}
