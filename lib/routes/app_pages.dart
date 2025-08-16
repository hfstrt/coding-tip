import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/home/screen/home.dart';
import 'package:coding_tip/features/profile/screen/profile_screen.dart';

class AppRoutePages {
  static var getPages = [
    GetPage(
      name: AppRoutes.start,
      page: () => HomeScreen(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfileScreen(),
      transition: Transition.downToUp,
    ),
  ];
}
