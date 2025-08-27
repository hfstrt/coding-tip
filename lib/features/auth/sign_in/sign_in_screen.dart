// // // import 'package:coding_tip/app_importer.dart';
// // // import 'package:flutter/material.dart';
// // //
// // //
// // // class SignInScreen extends StatelessWidget with CustomWidget {
// // //   const SignInScreen({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final size = MediaQuery.of(context).size;
// // //
// // //     return Scaffold(
// // //       body: Container(
// // //         decoration: const BoxDecoration(
// // //           gradient: appGradient,
// // //         ),
// // //         child: Center(
// // //           child: SingleChildScrollView(
// // //             padding: const EdgeInsets.all(xLargePadding),
// // //             child: Container(
// // //               padding: const EdgeInsets.all(xLargePadding),
// // //               width: size.width * 0.85,
// // //               height: size.height * 0.55,
// // //               alignment: Alignment.center,
// // //               decoration: BoxDecoration(
// // //                 color: Colors.white,
// // //                 borderRadius: BorderRadius.circular(xxLargeBorderRadius),
// // //                 boxShadow: const [
// // //                   BoxShadow(
// // //                     color: Colors.black12,
// // //                     blurRadius: 10,
// // //                     spreadRadius: 5,
// // //                   ),
// // //                 ],
// // //               ),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 mainAxisAlignment: MainAxisAlignment.center,
// // //                 children: [
// // //                   Text(hello, style: headingBold),
// // //                   Text(signInText, style: headingBold),
// // //                   gapHH,
// // //
// // //                   appTextField(label: email),
// // //                   gapH,
// // //                   appTextField(label: password, isPassword: true),
// // //
// // //                   Align(
// // //                     alignment: Alignment.centerRight,
// // //                     child: TextButton(
// // //                       onPressed: () {},
// // //                       child: Text(forgotPassword, style: linkText),
// // //                     ),
// // //                   ),
// // //
// // //                   gapHH,
// // //
// // //                   appButton(
// // //                     text: login.toUpperCase(),
// // //                     onPressed: () {
// // //                       Get.offAllNamed(AppRoutes.home);
// // //                     },
// // //                   ),
// // //                   gapH,
// // //
// // //                   Center(
// // //                     child: GestureDetector(
// // //                       onTap: () => Get.toNamed(AppRoutes.signup),
// // //                       child: Row(
// // //                         mainAxisAlignment: MainAxisAlignment.center,
// // //                         children: [
// // //                           Text(dontHaveAccount, style: secondaryLinkText),
// // //                           Text(signup, style: linkText),
// // //                         ],
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // //
// //
// //
// //
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:coding_tip/features/auth/controller/auth_controller.dart';
// // import 'package:coding_tip/app_importer.dart';
// //
// // import '../sign_up/sign_up_screen.dart';
// //
// // class SignInScreen extends StatelessWidget {
// //   SignInScreen({super.key});
// //   final _formKey = GlobalKey<FormState>();
// //   final emailController = TextEditingController();
// //   final passwordController = TextEditingController();
// //   final authController = Get.find<AuthController>();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Sign In")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Form(
// //           key: _formKey,
// //           child: Column(
// //             children: [
// //               CustomTextFormField(
// //                 hintText: "Enter Email",
// //                 icon: Icons.email,
// //                 controller: emailController,
// //                 validator: (v) =>
// //                 v!.isEmpty ? "Please enter email" : null,
// //               ),
// //               CustomTextFormField(
// //                 hintText: "Enter Password",
// //                 icon: Icons.lock,
// //                 isPassword: true,
// //                 controller: passwordController,
// //                 validator: (v) =>
// //                 v!.isEmpty ? "Please enter password" : null,
// //               ),
// //               gapH,
// //               ElevatedButton(
// //                 onPressed: () {
// //                   if (_formKey.currentState!.validate()) {
// //                     authController.login(
// //                       emailController.text.trim(),
// //                       passwordController.text.trim(),
// //                     );
// //                   }
// //                 },
// //                 child: const Text("Login"),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:coding_tip/app_importer.dart';
// import '../controller/auth_controller.dart';
//
// class SignInScreen extends StatefulWidget {
//   const SignInScreen({super.key});
//
//   @override
//   _SignInScreenState createState() => _SignInScreenState();
// }
//
// class _SignInScreenState extends State<SignInScreen> with CustomWidget {
//   final authController = Get.find<AuthController>();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   final _formKey = GlobalKey<FormState>();
//   bool _obscurePassword = true;
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(gradient: appGradient),
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(xLargePadding),
//             child: Container(
//               padding: const EdgeInsets.all(xLargePadding),
//               width: size.width * 0.85,
//               height: size.height * 0.55,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(xxLargeBorderRadius),
//                 boxShadow: const [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 10,
//                     spreadRadius: 5,
//                   ),
//                 ],
//               ),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(hello, style: headingBold),
//                     Text(signInText, style: headingBold),
//                     gapHH,
//
//                     // Email Field
//                     appTextField(
//                       label: email,
//                       controller: emailController,
//                     ),
//                     gapH,
//
//                     // Password Field with toggle icon
//                     TextField(
//                       controller: passwordController,
//                       obscureText: _obscurePassword,
//                       decoration: InputDecoration(
//                         labelText: password,
//                         border: const OutlineInputBorder(
//                             borderRadius:
//                             BorderRadius.all(Radius.circular(14))),
//                         enabledBorder: const OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(14)),
//                           borderSide: BorderSide(color: borderRed),
//                         ),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _obscurePassword
//                                 ? Icons.visibility_off
//                                 : Icons.visibility,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               _obscurePassword = !_obscurePassword;
//                             });
//                           },
//                         ),
//                       ),
//                     ),
//
//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: TextButton(
//                         onPressed: () {},
//                         child: Text(forgotPassword, style: linkText),
//                       ),
//                     ),
//
//                     gapHH,
//
//                     appButton(
//                       text: login.toUpperCase(),
//                       onPressed: () {
//                         if (_formKey.currentState!.validate()) {
//                           authController.login(
//                             emailController.text.trim(),
//                             passwordController.text.trim(),
//                           );
//                         }
//                       },
//                     ),
//                     gapH,
//
//                     Center(
//                       child: GestureDetector(
//                         onTap: () => Get.toNamed(AppRoutes.signup),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(dontHaveAccount, style: secondaryLinkText),
//                             Text(signup, style: linkText),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:coding_tip/app_importer.dart';
import '../controller/auth_controller.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> with CustomWidget {
  final authController = Get.put(AuthController()); // 👈 yahan Get.put kiya
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _obscurePassword = true;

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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(hello, style: headingBold),
                    Text(signInText, style: headingBold),
                    gapHH,

                    // ✅ Email Field as TextFormField
                    TextFormField(
                      controller: emailController,
                      decoration: const InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter email";
                        }
                        return null;
                      },
                    ),
                    gapH,

                    // ✅ Password Field as TextFormField
                    TextFormField(
                      controller: passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: "Password",
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                          borderSide: BorderSide(color: borderRed),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter password";
                        }
                        return null;
                      },
                    ),
                    gapH,

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(forgotPassword, style: linkText),
                      ),
                    ),
                    gapHH,

                    // ✅ Button
                    appButton(
                      text: login.toUpperCase(),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          authController.login(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          );
                        }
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
      ),
    );
  }
}
