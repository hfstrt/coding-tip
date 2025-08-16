

import 'package:coding_tip/app_importer.dart';
import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../common/widgets/custom/custom_widget.dart';
import '../sign_in/sign_in_screen.dart';

class SignupScreen extends StatelessWidget with CustomWidget {
  const SignupScreen({super.key});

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
                  Text("Create Your", style: headingBold),
                  Text("Account", style: headingBold),
                  const SizedBox(height: 35),

                  appTextField(label: "Name"),
                  const SizedBox(height: 15),
                  appTextField(label: "Email"),
                  const SizedBox(height: 15),
                  appTextField(label: "Password", isPassword: true),
                  const SizedBox(height: 15),
                  appTextField(label: "Confirm Password", isPassword: true),

                  const SizedBox(height: 90),

                  appButton(
                    text: "SIGN UP",
                    onPressed: () {},
                  ),
                  const SizedBox(height: 15),

                  Center(
                    child: GestureDetector(
                      onTap: () => Get.to(() => const SignInScreen()),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(haveAccount, style: secondaryLinkText),
                          Text("Sign In", style: linkText),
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
