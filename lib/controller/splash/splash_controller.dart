
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/controller/login/login_controller.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/features/auth/login/login_view.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';


class SplashController extends GetxController {
  // Get the existing AuthController instance
  late final AuthController authController;
  final LoginController loginController = Get.put(LoginController());

  @override
  void onInit() {
    super.onInit();
    // Find the existing AuthController instance
    authController = Get.find<AuthController>();
    checkTokenAndNavigate();
  }

  Future<void> checkTokenAndNavigate() async {
    try {
      // Add a small delay to ensure everything is initialized
      await Future.delayed(Duration(milliseconds: 200));

      final token = authController.getToken();
      debugPrint("token===>$token");
      debugPrint("isLoggedIn===> ${authController.isLoggedIn.value}");

      // Show splash for 3 seconds
      await Future.delayed(Duration(seconds: 3));

      // Always go to MainView — guests can browse freely.
      // Protected actions (booking, profile) will prompt login when tapped.
      Get.to(() => MainView(option: BottomNavigationOption.home));
    } catch (e) {
      debugPrint("Error in checkTokenAndNavigate: $e");
      Get.to(() => LoginView());
    }
  }
}