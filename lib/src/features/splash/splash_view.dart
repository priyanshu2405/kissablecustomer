import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/splash/splash_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  final SplashController splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
       height: Get.height,
       width: Get.width,
       decoration: BoxDecoration(
         gradient: LinearGradient(colors: [
           context.colorScheme.onTertiaryFixed,
           context.colorScheme.primary
         ],
           begin: Alignment.topLeft,
           end: Alignment.bottomRight,
         ),
       ),
       child: Center(child: ImageFromAsset(AppIcons.appLogo)),
     ),
    );
  }
}
