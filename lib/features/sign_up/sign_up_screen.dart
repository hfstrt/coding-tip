import 'package:coding_tip/app_importer.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget with CustomWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: appGradient),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(xLargePadding),
            child: Container(
              padding: const EdgeInsets.all(xLargePadding),
              width: size.width * 0.85,
              height: size.height * 0.60,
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
                  Text(create, style: headingBold),
                  Text(account, style: headingBold),
                  gapHH,
                  appTextField(label: name),
                  gapH,
                  appTextField(label: email),
                  gapH,
                  appTextField(label: password, isPassword: true),
                  gapH,
                  appTextField(label: confirmPassword, isPassword: true),
                  gapHH,
                  appButton(text: signup.toUpperCase(), onPressed: () {}),
                  gapH,
                  Center(
                    child: GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.signin),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(haveAccount, style: secondaryLinkText),
                          Text(login, style: linkText),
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
