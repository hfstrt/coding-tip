import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: appGradient),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png", width: size.width * 0.4),
            Text(appName, style: xxLargeBoldText.copyWith(color: Colors.white)),
            gapSmH,
            Text(tagline, style: mediumText.copyWith(color: Colors.white70)),
            gapHH,
            _buildButton(
              text: login,
              onTap: () => Get.toNamed(AppRoutes.signin),
              background: Colors.white,
              foreground: darkRed,
            ),
            gapH,
            _buildButton(
              text: signup,
              onTap: () => Get.toNamed(AppRoutes.signup),
              background: lightRed,
              foreground: Colors.white,
            ),
            gapHH,
            Text(
              socialLogin,
              style: mediumText.copyWith(color: Colors.white70),
            ),
            gapSmH,
            Obx(() => _buildButton(
              text: authController.isLoading.value ? "Signing in..." : googleLogin,
              onTap: authController.isLoading.value
                  ? () {} // Disable button while loading
                  : () => authController.loginWithGoogle(),
              background: lightRed,
              foreground: Colors.white,
              icon: "assets/images/google.png",
              isLoading: authController.isLoading.value,
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onTap,
    required Color background,
    required Color foreground,
    String? icon,
    bool isLoading = false,
  }) {
    return SizedBox(
      width: 300,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: background.withOpacity(0.6),
          disabledForegroundColor: foreground.withOpacity(0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(xxLargeBorderRadius),
          ),
          padding: const EdgeInsets.symmetric(vertical: xLargePadding),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(foreground),
                ),
              )
            else if (icon != null)
              Image.asset(icon, height: 22, width: 22),

            if ((icon != null && !isLoading) || isLoading) gapW,
            Text(text),
          ],
        ),
      ),
    );
  }
}
