class ProductModel {
  String? id;
  String? productName;
  String? productSlug;
  String? mainImage;
  num? productPrice;
  num? productDiscountPrice;
  num? productQuantity;
  String? productUnit;
  bool? productOffer;
  Category? category;
  Company? company;

  ProductModel(
      {this.id,
      this.productName,
      this.productSlug,
      this.mainImage,
      this.productPrice,
      this.productDiscountPrice,
      this.productQuantity,
      this.productUnit,
      this.productOffer,
      this.category,
      this.company});

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    productName = json['product_name'];
    productSlug = json['product_slug'];
    mainImage = json['main_image'];
    productPrice = json['product_price'];
    productDiscountPrice = json['product_discount_price'];
    productQuantity = json['product_quantity'];
    productUnit = json['product_unit'];
    productOffer = json['product_offer'];
    category = json['category'] != null
        ? new Category.fromJson(json['category'])
        : null;
    company =
        json['company'] != null ? new Company.fromJson(json['company']) : null;
  }


}

class Category {
  String? categoryName;

  Category({this.categoryName});

  Category.fromJson(Map<String, dynamic> json) {
    categoryName = json['category_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_name'] = this.categoryName;
    return data;
  }
}

class Company {
  String? companyName;

  Company({this.companyName});

  Company.fromJson(Map<String, dynamic> json) {
    companyName = json['company_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['company_name'] = this.companyName;
    return data;
  }
}
