import 'package:coding_tip/data/strings.dart';
import 'package:coding_tip/general_bindings.dart';
import 'package:coding_tip/routes/app_observers.dart';
import 'package:coding_tip/routes/app_pages.dart';
import 'package:coding_tip/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'features/post_view/screen/settings/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(SettingsController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(primarySwatch: Colors.purple),
      initialBinding: GeneralBindings(),
      navigatorObservers: [AppRouteObservers()],
      getPages: AppRoutePages.getPages,
      initialRoute: AppRoutes.start,
    );
  }
}









