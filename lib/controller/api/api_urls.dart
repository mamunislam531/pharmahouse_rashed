class Apis {
  /// Replace baseIP when you run in your localHost or live server.
  // static String baseIP = 'http://192.168.0.162:8080/';
  static String baseIP = 'https://pharmademobackend.classicecommerce.com/';
  // static String baseIP = 'http://192.168.0.167:5000/';
  static String loginUrl = "${baseIP}api/v1/user/login";
  static String imageUrl = "${baseIP}api/v1/image_upload";
  static String registrationUrl = "${baseIP}api/v1/user";
  static String forgetPasswordUrl = "${baseIP}api/v1/user/forgetPassword";
  static String setNewPasswordUrl = "${baseIP}api/v1/user/setNewPassword";
  static String resentOtpUrl = "${baseIP}api/v1/user/resend_otp";
  static String bannerUrl = "${baseIP}api/v1/banner";
  static String categoryUrl = "${baseIP}api/v1/category";
  static String companyUrl = "${baseIP}api/v1/company";
  static String offerProductUrl = "${baseIP}api/v1/product/offer_search_product";
  static String jusForYouProductUrl = "${baseIP}api/v1/product";
  static String productUrl = "${baseIP}api/v1/product/search_product";
  static String productDetailsUrl = "${baseIP}api/v1/product/";
  static String relatedProductUrl = "${baseIP}api/v1/product/related_product";
  static String cartProductUrl = "${baseIP}api/v1/product/cart_product";
  static String settingUrl = "${baseIP}api/v1/setting";
  static String profileUrl = "${baseIP}api/v1/get_me";
  static String orderSubmitUrl = "${baseIP}api/v1/order";
  static String orderTrackUrl = "${baseIP}api/v1/order?customer_id=";
  static String orderDetailsTrackUrl = "${baseIP}api/v1/order/self_order/";
  static String welcomeUrl = "${baseIP}api/v1/setting/wellcome_data";
  static String appVersion = "${baseIP}api/v1/setting/version";
}
