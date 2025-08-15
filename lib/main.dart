import 'package:coding_tip/data/strings.dart';
import 'package:coding_tip/features/home/screen/home.dart';
import 'package:coding_tip/general_bindings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(primarySwatch: Colors.purple),
      initialBinding: GeneralBindings(),
      home: HomeScreen(),
    );
  }
}
