import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/settings/settings_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/helper.dart';
import 'package:kissable_userapp/src/utils/utils.dart';

class ChangePasswordController extends GetxController {
  final currentController = TextEditingController();
  final newController = TextEditingController();
  final reeTypeController = TextEditingController();
  var isLoading = false.obs;
  final Utils utils = Utils();
  final formKey = GlobalKey<FormState>();
  final errorText = RxString("");

  bool validatePassword(String password) {
    if (password.isEmpty) {
      errorText.value = S.current.please_enter_password;
      return false;
    }
    if (password.length < 8) {
      errorText.value = S.current.min_8_chars_required;
      return false;
    }
    if (!password.contains(RegExp(r'[A-Z]'))) {
      errorText.value = S.current.at_least_1_uppercase;
      return false;
    }
    if (!password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) {
      errorText.value = S.current.at_least_1_special_char;
      return false;
    }
    return true;
  }


  Future<void> changePasswordUser(
    BuildContext context,
    GlobalKey<FormState> loginFormKey,
  ) async {
    // Make sure form exists
    if (loginFormKey.currentState == null) return;

    if (loginFormKey.currentState!.validate()) {
      // Check if password is valid
      if (!validatePassword(newController.text)) {
        showSnackbar(
          errorText.isNotEmpty ? "$errorText" : "Invalid password",
          context,
        );
        return;
      }

      // Check if passwords match
      if (newController.text != reeTypeController.text) {
        showSnackbar("Passwords do not match", context);
        return;
      }

      // Call API
      await changePassword();
    }
  }

  Future<void> changePassword() async {
    isLoading.value = true; // Start loading

    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'change_password',
        body: {
          // "old_password" : currentController.text,
          // "new_password" : newController.text,
          // "confirm_password" : reeTypeController.text
          "old_password": currentController.text,
          "password": newController.text,
          "confirm_password": reeTypeController.text,
        },
      );

      debugPrint("Password change response: ${response['message']}");
      if (response['status'] == true) {
        debugPrint("Password change response: ${response['message']}");
        Get.to(() => SettingsView());
      } else {
        Get.snackbar(
          S.current.error,
          response['message'] ?? "",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("Error in changePassword: $e");
      Get.snackbar(
        S.current.error,
        "$e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
