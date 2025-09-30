class CompanyModel {
  String? id;
  String? companyName;
  String? companyLogo;

  CompanyModel({this.id, this.companyName, this.companyLogo});

  CompanyModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    companyName = json['company_name'];
    companyLogo = json['company_logo'];
  }

  
}
