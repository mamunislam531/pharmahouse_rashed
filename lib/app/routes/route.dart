// App Route
import 'package:pharmahouse/app/routes/route_names.dart';
import 'package:pharmahouse/view/screen/cart/cart.dart';
import 'package:pharmahouse/view/screen/home/home.dart';
import 'package:pharmahouse/view/screen/my_order/my_order.dart';
import 'package:pharmahouse/view/screen/profile/profile.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import '../../view/screen/authentication/auth_select.dart';
import '../../view/screen/navigation/nav_bar.dart';
import '../../view/screen/product/all_product/all_product.dart';
import '../../view/screen/product/details/details.dart';
import '../../view/screen/splash/splash.dart';
import '../../view/screen/welcome/welcome.dart';
import '../core/bindings/initial.dart';

class AppPages {
  static final routes = [
    GetPage(name: RouteName.initialRoute, page: () => SplashView(), binding: InitialBinding()),
    GetPage(name: RouteName.homeRoute, page: () => HomeView()),
    GetPage(name: RouteName.cartRoute, page: () => CartView()),
    GetPage(name: RouteName.productRoute, page: () => AllProductView()),
    GetPage(name: RouteName.productDetailsRoutes, page: () => ProductDetailsView()),
    GetPage(name: RouteName.myOrderRoute, page: () => MyOrderPage()),
    GetPage(name: RouteName.profileRoute, page: () => ProfileView()),
    GetPage(name: RouteName.authSelectRoute, page: () => AuthSelectScreen()),
    GetPage(name: RouteName.bottomBarRoute, page: () => BottomNavigationBarView()),
    GetPage(name: RouteName.welcomeViewRoute, page: () => WelcomeView()),
  ];
}
