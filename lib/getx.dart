import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x/screens/screen.dart';

class Getx extends StatelessWidget {
  const Getx({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "GetX Management",
      home: Screen(),
    );
  }
}
