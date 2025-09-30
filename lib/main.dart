import 'package:app_links/app_links.dart';
import 'package:pharmahouse/app/routes/route_names.dart';
import 'package:pharmahouse/utils/settings/easyloading_settings.dart';
import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/utils/local_storage/local_storage.dart';
import 'package:pharmahouse/utils/settings/localization.dart';
import 'package:pharmahouse/utils/theme/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'app/routes/route.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  EasyloadingSettings().easyloadingSetting();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: AppColors.primaryLightColor,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black12,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  final language = await LocalData().readData(key: "language");
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) => runApp(MyApp(languageType: language.isEmpty ? "en" : language)));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.languageType});
  final String languageType;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AppLinks _appLinks = AppLinks();

  @override
  void initState() {
    super.initState();
    _initDeepLinks();
  }

  void _initDeepLinks() async {
    final uri = await _appLinks.getInitialLink();
    if (uri != null) _handleUri(uri);

    _appLinks.uriLinkStream.listen((uri) {
      _handleUri(uri);
    });
  }

  void _handleUri(Uri uri) {
    if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'product-details') {
      final productId = uri.pathSegments[1];
      Get.offNamed(RouteName.productDetailsRoutes, arguments: productId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      builder: EasyLoading.init(),
      debugShowCheckedModeBanner: false,
      theme: LightThemes.light,
      translations: Localization(),
      locale: Locale("${widget.languageType}"),
      initialRoute: RouteName.initialRoute,
      getPages: AppPages.routes,
    );
  }
}
