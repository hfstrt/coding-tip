import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';

class SignInController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthController _authController = AuthController.instance;

  var isLoading = false.obs;

  Future<void> signIn() async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;
      await _authController.signIn(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    await _authController.signInWithGoogle();
  }

  Future<void> forgotPassword() async {
    if (emailController.text.trim().isEmpty) {
      Get.snackbar(
        "Email Required",
        "Please enter your email address first",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    await _authController.sendPasswordResetEmail(emailController.text.trim());
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
