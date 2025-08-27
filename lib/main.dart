import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/data/service/profile_service.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';
import 'package:coding_tip/features/profile/controller/profile_controller.dart';
import 'package:coding_tip/features/setting/controller/setting_controller.dart';
import 'package:coding_tip/firebase_options.dart';
import 'package:coding_tip/general_bindings.dart';
import 'package:coding_tip/routes/app_observers.dart';
import 'package:coding_tip/routes/app_pages.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'themes/app_theme.dart'; // Import your theme file

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Get.putAsync<ProfileService>(() => ProfileService().init());
  Get.put(AuthController());
  Get.put(ProfileController());
  Get.put(SettingsController());
  Get.put(ThemeController()); // Initialize theme controller
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: appName,
        initialBinding: GeneralBindings(),
        navigatorObservers: [AppRouteObservers()],
        getPages: AppRoutePages.getPages,
        initialRoute:AuthController.instance.isAuthenticated? AppRoutes.home: AppRoutes.start,

        // Theme configuration
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,

        // Performance optimizations
        defaultTransition: Transition.cupertino,
        transitionDuration: const Duration(milliseconds: 300),
        smartManagement: SmartManagement.keepFactory,
      ),
    );
  }
}