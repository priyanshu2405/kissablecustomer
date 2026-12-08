import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class MainController extends GetxController {
  BottomNavigationOption navOption = BottomNavigationOption.home;
  void onTabChange(BottomNavigationOption value) {
    navOption = value;
    update();
  }

  final RxBool isLoggingOut = false.obs;



  final AuthController authController = Get.put(AuthController());

  Future<void> logoutUser() async {
    isLoggingOut.value = true; // Start loading

    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'logout',
        body: {},
      );

      if (response['status'] == true) {
        debugPrint("message : ${response['message']}");
        await authController.logout();
      } else {
        // Handle case when API doesn't return expected data
        Get.snackbar(
          S.current.error,
          S.current.logoutFailed,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("Error in logoutUser: $e");
      Get.snackbar(
        S.current.error,
        S.current.logoutFailedConnection,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoggingOut.value = false; // Stop loading in all cases
    }
  }


}