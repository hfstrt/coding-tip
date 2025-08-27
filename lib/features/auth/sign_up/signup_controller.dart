import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';

class SignUpController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final AuthController _authController = AuthController.instance;

  var isLoading = false.obs;

  Future<void> signUp() async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;
      await _authController.signUp(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      isLoading.value = false;
    }
  }

  Future<void> signUpWithGoogle() async {
    await _authController.signInWithGoogle();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
