// import 'package:coding_tip/data/strings.dart';
// import 'package:coding_tip/general_bindings.dart';
// import 'package:coding_tip/routes/app_observers.dart';
// import 'package:coding_tip/routes/app_pages.dart';
// import 'package:coding_tip/routes/app_routes.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: appName,
//       theme: ThemeData(primarySwatch: Colors.purple),
//       initialBinding: GeneralBindings(),
//       navigatorObservers: [AppRouteObservers()],
//       getPages: AppRoutePages.getPages,
//       initialRoute: AppRoutes.start,
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'features/splash/welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Fitness Club",
      theme: ThemeData(fontFamily: "Poppins"),
      home: const WelcomeScreen(),
    );
  }
}









