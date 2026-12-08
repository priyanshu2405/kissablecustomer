import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/services/api_message_string_file.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/auth/login/login_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/utils.dart';

class ForgotPassWordController extends GetxController {
  final forGotPasswordEmailCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final Utils utils = Utils();
  var isForgotPassword = false.obs;

  Future<void>  forgotPassword() async {
    isForgotPassword.value = true; // Start loading

    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'forgot_password',
        body: {"email": forGotPasswordEmailCtrl.text},
        // isShow: true,
      );

      debugPrint("message: ${response['message']}");
      if (response['status'] == true) {
        Get.snackbar(
          S.current.successful,
          ApiMessageStringFile.getApiErrorMessage("${response['message']}"),
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFF45197),
          colorText: Colors.white,
        );
        debugPrint("status : ${response['status']}");
        Get.offAll(() => LoginView());
      } else {
        // Handle case when API doesn't return expected data
        Get.snackbar(
          S.current.error,
          ApiMessageStringFile.getApiErrorMessage("${response["error_message"]}"),
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("Error in resendOtp: $e"); // Updated error message
      Get.snackbar(
        S.current.error,
        ApiMessageStringFile.getApiErrorMessage("$e"),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isForgotPassword.value = false; // Stop loading in all cases
    }
  }
}
