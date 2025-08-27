import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/auth/sign_in/signin_controller.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget with CustomWidget {
  SignInScreen({super.key});

  final SignInController controller = Get.put(SignInController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: appGradient,
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(xLargePadding),
            child: Form(
              key: controller.formKey,
              child: Container(
                padding: const EdgeInsets.all(xLargePadding),
                width: size.width * 0.85,
                constraints: BoxConstraints(
                  minHeight: size.height * 0.55,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(xxLargeBorderRadius),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(hello, style: headingBold),
                    Text(signInText, style: headingBold),
                    gapHH,

                    // Email Field
                    TextFormField(
                      controller: controller.emailController,
                      decoration: InputDecoration(
                        labelText: email,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(mediumBorderRadius),
                        ),
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!GetUtils.isEmail(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    gapH,

                    // Password Field
                    TextFormField(
                      controller: controller.passwordController,
                      decoration: InputDecoration(
                        labelText: password,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(mediumBorderRadius),
                        ),
                        prefixIcon: const Icon(Icons.lock_outlined),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),

                    // Forgot Password Link
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: controller.forgotPassword,
                        child: Text(forgotPassword, style: linkText),
                      ),
                    ),

                    gapHH,

                    // Sign In Button
                    Obx(() => SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : controller.signIn,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: largePadding),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(mediumBorderRadius),
                          ),
                        ),
                        child: controller.isLoading.value
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white),
                          ),
                        )
                            : Text(
                          login.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )),
                    gapH,

                    // Sign Up Link
                    Center(
                      child: GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.signup),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(dontHaveAccount, style: secondaryLinkText),
                            Text(signup, style: linkText),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
