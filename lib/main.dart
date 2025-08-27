import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';
import 'package:coding_tip/features/setting/controller/setting_controller.dart';
import 'package:coding_tip/general_bindings.dart';
import 'package:coding_tip/routes/app_observers.dart';
import 'package:coding_tip/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'themes/app_theme.dart'; // Import your theme file

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(AuthController());
  Get.put(SettingsController());
  Get.put(ThemeController()); // Initialize theme controller
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder:
          (themeController) => GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: appName,
            initialBinding: GeneralBindings(),
            navigatorObservers: [AppRouteObservers()],
            getPages: AppRoutePages.getPages,
            initialRoute:
            AuthController.instance.isLoggedIn.value
                    ? AppRoutes.home
                    : AppRoutes.start,

            // Theme configuration
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode:
                themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          ),
    );
  }
}
