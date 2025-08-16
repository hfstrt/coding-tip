import 'package:coding_tip/app_importer.dart';
import 'package:flutter/material.dart';


class SignInScreen extends StatelessWidget with CustomWidget {
  const SignInScreen({super.key});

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
            child: Container(
              padding: const EdgeInsets.all(xLargePadding),
              width: size.width * 0.85,
              height: size.height * 0.55,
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
                children: [
                  Text(hello, style: headingBold),
                  Text(signInText, style: headingBold),
                  gapHH,

                  appTextField(label: email),
                  gapH,
                  appTextField(label: password, isPassword: true),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(forgotPassword, style: linkText),
                    ),
                  ),

                  gapHH,

                  appButton(
                    text: login.toUpperCase(),
                    onPressed: () {
                      Get.offAllNamed(AppRoutes.home);
                    },
                  ),
                  gapH,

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
    );
  }
}


