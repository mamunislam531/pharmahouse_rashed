class WelcomeModel {
  String? sId;
  String? welcomeScreenOne;
  String? welcomeScreenTwo;
  String? welcomeScreenThree;
  String? loginScreen;

  WelcomeModel(
      {this.sId,
      this.welcomeScreenOne,
      this.welcomeScreenTwo,
      this.welcomeScreenThree,
      this.loginScreen});

  WelcomeModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    welcomeScreenOne = json['welcome_screen_one'];
    welcomeScreenTwo = json['welcome_screen_two'];
    welcomeScreenThree = json['welcome_screen_three'];
    loginScreen = json['login_screen'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['welcome_screen_one'] = this.welcomeScreenOne;
    data['welcome_screen_two'] = this.welcomeScreenTwo;
    data['welcome_screen_three'] = this.welcomeScreenThree;
    data['login_screen'] = this.loginScreen;
    return data;
  }
}
