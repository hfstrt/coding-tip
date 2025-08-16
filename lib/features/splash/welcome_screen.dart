
import 'package:coding_tip/app_importer.dart';
import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../sign_in/sign_in_screen.dart';
import '../sign_up/sign_up_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [darkRed, lightRed],
            begin: Alignment.bottomLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png",
                height: size.height * 0.2, width: size.width * 0.4),
            const SizedBox(height: 15),

            const Text(
              appName,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),

            const Text(
              tagline,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 40),

            _buildButton(
              text: login,
              onTap: () => Get.to(() => const SignInScreen()),
              background: Colors.white,
              foreground: darkRed,
            ),
            const SizedBox(height: 15),

            _buildButton(
              text: signup,
              onTap: () => Get.to(() => const SignupScreen()),
              background: lightRed,
              foreground: Colors.white,
            ),
            const SizedBox(height: 30),

            const Text(socialLogin,
                style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 10),

            _buildButton(
              text: googleLogin,
              onTap: () {},
              background: lightRed,
              foreground: Colors.white,
              icon: "assets/images/google.png",
            ),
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
  }) {
    return SizedBox(
      width: 300,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null)
              Image.asset(icon, height: 22, width: 22),
            if (icon != null) const SizedBox(width: 10),
            Text(text),
          ],
        ),
      ),
    );
  }
}
