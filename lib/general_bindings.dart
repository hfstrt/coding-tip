import 'package:coding_tip/data/service/chat_service.dart';
import 'package:coding_tip/data/service/message_service.dart';
import 'package:coding_tip/data/service/notification_service.dart';
import 'package:coding_tip/data/service/post_service.dart';
import 'package:coding_tip/data/service/profile_service.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';
import 'package:coding_tip/features/home/controller/home_controller.dart';
import 'package:coding_tip/features/message/controller/message_controller.dart';
import 'package:coding_tip/features/notification/controller/notification_controller.dart';
import 'package:coding_tip/features/post/controller/make_post_controller.dart';
import 'package:coding_tip/features/post_view/controller/post_view_controller.dart';
import 'package:coding_tip/features/profile/controller/profile_controller.dart';
import 'package:coding_tip/features/search/controller/search_controller.dart';
import 'package:coding_tip/features/setting/controller/setting_controller.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:get/get.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    // Controllers
    Get.put(AuthController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
    Get.put(PostViewController(), permanent: true);
    Get.put(MakePostController(), permanent: true);
    Get.put(ThemeController(), permanent: true);

    Get.lazyPut(() => SettingsController(), fenix: true);
    Get.lazyPut(() => NotificationController(), fenix: true);
    Get.lazyPut(() => MySearchController(), fenix: true);
    Get.lazyPut(() => MessageController(), fenix: true);

    // Services
    Get.lazyPut(() => ProfileService(), fenix: true);
    Get.lazyPut(() => PostService(), fenix: true);
    Get.lazyPut(() => NotificationService(), fenix: true);
    Get.lazyPut(() => MessageService(), fenix: true);
    Get.lazyPut(() => ChatService(), fenix: true);
  }
}
