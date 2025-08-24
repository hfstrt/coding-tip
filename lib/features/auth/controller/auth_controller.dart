// //
// // import 'package:get/get.dart';
// // import 'package:coding_tip/routes/app_pages.dart';
// //
// // import '../../../main.dart';
// //
// // class AuthController extends GetxController {
// //   var isLoggedIn = false.obs;
// //
// //   final RxString email = "".obs;
// //   final RxString password = "".obs;
// //
// //   /// Login
// //   Future<void> login(String email, String password) async {
// //     if (email.isEmpty || password.isEmpty) {
// //       Get.snackbar("Error", "Please fill all fields");
// //       return;
// //     }
// //
// //     if (email == "test@test.com" && password == "123456") {
// //       isLoggedIn.value = true;
// //       Get.offAllNamed(AppRoutes.home);
// //     } else {
// //       Get.snackbar("Login Failed", "Invalid credentials");
// //     }
// //   }
// //
// //   /// Signup (demo only)
// //   Future<void> signup(String email, String password) async {
// //     if (email.isEmpty || password.isEmpty) {
// //       Get.snackbar("Error", "Please fill all fields");
// //       return;
// //     }
// //     Get.snackbar("Success", "Account created. Please login.");
// //     Get.offAllNamed(AppRoutes.signin);
// //   }
// //
// //   /// Logout
// //   Future<void> logout() async {
// //     isLoggedIn.value = false;
// //     Get.offAllNamed(AppRoutes.welcome);
// //   }
// // }
// //
// //
//
//
// import 'package:get/get.dart';
// import 'package:coding_tip/routes/app_pages.dart';
// import '../../../main.dart';
//
// class UserModel {
//   final String name;
//   final String email;
//   final String password;
//
//   UserModel({
//     required this.name,
//     required this.email,
//     required this.password,
//   });
//
//   Map<String, dynamic> toJson() => {
//     'name': name,
//     'email': email,
//     'password': password,
//   };
//
//   factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
//     name: json['name'],
//     email: json['email'],
//     password: json['password'],
//   );
// }
//
//
// class AuthController extends GetxController {
//   var isLoggedIn = false.obs;
//   final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
//
//   final RxList<UserModel> users = <UserModel>[].obs;
//
//   /// Sign Up
//   void signup({
//     required String name,
//     required String email,
//     required String password,
//   }) {
//     if (name.isEmpty || email.isEmpty || password.isEmpty) {
//       Get.snackbar("Error", "Please fill all fields");
//       return;
//     }
//
//     // Check if email already exists
//     final exists = users.any((u) => u.email == email);
//     if (exists) {
//       Get.snackbar("Error", "Email already registered");
//       return;
//     }
//
//     final user = UserModel(name: name, email: email, password: password);
//     users.add(user);
//
//     Get.snackbar("Success", "Account created. Please login.");
//     Get.offAllNamed(AppRoutes.signin);
//   }
//
//   /// Login
//   void login(String email, String password) {
//     if (email.isEmpty || password.isEmpty) {
//       Get.snackbar("Error", "Please fill all fields");
//       return;
//     }
//
//     final user = users.firstWhereOrNull(
//             (u) => u.email == email && u.password == password);
//
//     if (user != null) {
//       currentUser.value = user;
//       isLoggedIn.value = true;
//       Get.offAllNamed(AppRoutes.home);
//     } else {
//       Get.snackbar("Login Failed", "Invalid email or password");
//     }
//   }
//
//   /// Logout
//   void logout() {
//     isLoggedIn.value = false;
//     currentUser.value = null;
//     Get.offAllNamed(AppRoutes.welcome);
//   }
// }




import 'package:get/get.dart';
import '../../../main.dart';

class UserModel {
  final String name;
  final String email;
  final String password;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'password': password,
  };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json['name'],
    email: json['email'],
    password: json['password'],
  );
}

class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  final RxList<UserModel> users = <UserModel>[].obs;

  /// Sign Up
  void signup({
    required String name,
    required String email,
    required String password,
  }) {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    // Check if email already exists
    final exists = users.any((u) => u.email == email);
    if (exists) {
      Get.snackbar("Error", "Email already registered");
      return;
    }

    final user = UserModel(name: name, email: email, password: password);
    users.add(user);

    print("User signed up: ${user.email}");
    Get.snackbar("Success", "Account created. Please login.");
    Get.offAllNamed(AppRoutes.home);
  }

  /// Login
  void login(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    if (users.isEmpty) {
      Get.snackbar("Login Failed", "No users found. Please sign up first.");
      return;
    }

    final user = users.firstWhereOrNull(
          (u) => u.email == email && u.password == password,
    );

    if (user != null) {
      currentUser.value = user;
      isLoggedIn.value = true;
      print("Login successful: ${user.email}");
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.snackbar("Login Failed", "Invalid email or password");
    }
  }

  /// Logout
  void logout() {
    print("User logged out: ${currentUser.value?.email}");
    isLoggedIn.value = false;
    currentUser.value = null;
    Get.offAllNamed(AppRoutes.welcome);
  }
}
