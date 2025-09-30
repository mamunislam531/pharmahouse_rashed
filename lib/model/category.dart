class CategoryModel {
  String? id;
  String? categoryName;
  String? categoryLogo;

  CategoryModel({this.id, this.categoryName, this.categoryLogo});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    categoryName = json['category_name'];
    categoryLogo = json['category_logo'];
  }

 
}
