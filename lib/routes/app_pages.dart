import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/chat/screen/chat_screen.dart';
import 'package:coding_tip/features/home/screen/home.dart';
import 'package:coding_tip/features/message/screen/message_screen.dart';
import 'package:coding_tip/features/post/screen/make_post_screen.dart';
import 'package:coding_tip/features/profile/screen/profile_screen.dart';
import 'package:coding_tip/features/search/screen/search_screen.dart';
import 'package:coding_tip/features/auth/sign_in/sign_in_screen.dart';
import 'package:coding_tip/features/auth/sign_up/sign_up_screen.dart';
import 'package:coding_tip/features/auth/splash/welcome_screen.dart';

class AppRoutePages {
  static var getPages = [
    GetPage(
      name: AppRoutes.start,
      page: () => WelcomeScreen(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => SignupScreen(),
      transition: Transition.size,
    ),
    GetPage(
      name: AppRoutes.signin,
      page: () => SignInScreen(),
      transition: Transition.size,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      transition: Transition.size,
    ),
    GetPage(
      name: AppRoutes.makePost,
      page: () => MakePostScreen(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: AppRoutes.myProfile,
      page: () => ProfileScreen(isMyProfile: true,),
      transition: Transition.upToDown,
    ),
    GetPage(
      name: AppRoutes.userProfile,
      page: () => ProfileScreen(isMyProfile: false,),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: AppRoutes.search,
      page: () => SearchScreen(),
      transition: Transition.upToDown,
    ),
    GetPage(
      name: AppRoutes.message,
      page: () => MessageScreen(),
      transition: Transition.upToDown,
    ),
    GetPage(
      name: AppRoutes.chat,
      page: () => ChatScreen(),
      transition: Transition.size,
    ),
  ];
}
