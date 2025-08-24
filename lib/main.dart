// import 'package:coding_tip/app_importer.dart';
// import 'package:coding_tip/features/profile/screen/profile_screen.dart';
// import 'package:coding_tip/features/setting/controller/setting_controller.dart';
// import 'package:coding_tip/general_bindings.dart';
// import 'package:coding_tip/routes/app_observers.dart';
// import 'package:coding_tip/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'themes/app_theme.dart'; // Import your theme file
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   Get.put(SettingsController());
//   Get.put(ThemeController()); // Initialize theme controller
//   // Get.put(ProfileController()); // Initialize theme controller
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<ThemeController>(
//       builder: (themeController) => GetMaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: appName,
//         initialBinding: GeneralBindings(),
//         navigatorObservers: [AppRouteObservers()],
//         getPages: AppRoutePages.getPages,
//         initialRoute: AppRoutes.start,
//
//         // Theme configuration
//         theme: AppTheme.lightTheme,
//         darkTheme: AppTheme.darkTheme,
//         themeMode: themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,
//
//       ),
//     );
//   }
// }

import 'package:coding_tip/features/post_view/controller/post_view_controller.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:coding_tip/routes/app_pages.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';

import 'features/auth/sign_in/sign_in_screen.dart';
import 'features/auth/sign_up/sign_up_screen.dart';
import 'features/home/screen/home.dart';
import 'features/notification/controller/notification_controller.dart';
import 'features/profile/controller/profile_controller.dart';
import 'features/setting/controller/setting_controller.dart';
import 'features/splash/welcome_screen.dart'; // 👈 ThemeController import

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(SettingsController());
  Get.put(PostViewController());
  Get.put(NotificationController());
  Get.put(ThemeController());
  Get.put(AuthController());
  Get.put(ThemeController());
  Get.put(ProfileController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final themeController = Get.find<ThemeController>();

    return Obx(() => GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Coding Tip",

        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,

      initialRoute: authController.isLoggedIn.value
          ? AppRoutes.home
          : AppRoutes.welcome,

      getPages: AppRoutePages.getPages,
    ));
  }
}


class AppRoutes {
  static const welcome = "/welcome";
  static const signin = "/signin";
  static const signup = "/signup";
  static const home = "/home";
  static const myProfile = "/profile";
  static const search = "/search";
  static const message = "/message";
  static const makePost = "/makePost";
}

class AppRoutePages {
  static final getPages = [
    GetPage(name: AppRoutes.welcome, page: () => const WelcomeScreen()),
    GetPage(name: AppRoutes.signin, page: () => SignInScreen()),
    GetPage(name: AppRoutes.signup, page: () => SignUpScreen()),
    GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
  ];
}
