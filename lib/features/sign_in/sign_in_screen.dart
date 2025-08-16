

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:coding_tip/common/styles/text_styles.dart';
import 'package:coding_tip/data/strings.dart';
import '../../routes/app_routes.dart';
import '../../utils/colors.dart';
import '../../common/widgets/custom/custom_widget.dart';
import '../sign_up/sign_up_screen.dart';


class SignInScreen extends StatelessWidget with CustomWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [darkRed, lightRed],
            begin: Alignment.bottomLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              padding: const EdgeInsets.all(20),
              width: size.width * 0.85,
              height: size.height * 0.70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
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
                children: [
                  Text(hello, style: headingBold),
                  Text(signInText, style: headingBold),
                  const SizedBox(height: 50),

                  appTextField(label: "Email"),
                  const SizedBox(height: 15),
                  appTextField(label: "Password", isPassword: true),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(forgotPassword, style: linkText),
                    ),
                  ),

                  const SizedBox(height: 158),

                  appButton(
                    text: "SIGN IN",
                    onPressed: () {
                      Get.toNamed(AppRoutes.home);
                    },
                  ),
                  const SizedBox(height: 15),

                  Center(
                    child: GestureDetector(
                      onTap: () => Get.to(() => const SignupScreen()),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(dontHaveAccount, style: secondaryLinkText),
                          Text("Sign up", style: linkText),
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
    );
  }
}


