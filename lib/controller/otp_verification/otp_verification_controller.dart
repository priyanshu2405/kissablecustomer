import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/services/api_message_string_file.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/features/auth/select_location/select_location_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/utils.dart';

class OtpVerificationController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final Utils utils = Utils();
  final otpController = TextEditingController();
  final AuthController authController = Get.put(AuthController());
  var isLoading = false.obs;
  var isReSendCode = false.obs;
  Future<void> verifyOtp(String emailId) async {
    isLoading.value = true;

    var  body = {
        "email":emailId,
        "otp":otpController.text
       // false, true
    };
    debugPrint("body : $body");
    try {
      final response = await ApiService.post(
          isShow: true,
          endpoint: 'verify_otp',
          body:  body
      );


      debugPrint("Status: ${response['status']}");
      debugPrint("Message: ${response['message']}");
      debugPrint("id: ${response['data']["id"]}");
      debugPrint("otp: ${response['data']["otp"]}");
      if (response['status'] == true) {
        await authController.storeUserData(
          accessToken: response['data']["access_token"],
          id: response['data']["id"].toString(),
          email: response['data']["email"],
        );
        // Get.to(SelectLocationView());

        /// todo : user app
        Get.to(SelectLocationView());


        /// todo : e-commerce App
        // Get.to(() => SubscriptionPackagesScreen());
      }

    } catch (e) {
      debugPrint("Error in createUser: $e");
    } finally {
      isLoading.value = false; // Stop loading in all cases
    }
  }

  Future<void> resendOtp({required String userId}) async {
    isReSendCode.value = true; // Start loading

    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'resend_otp',
        body: {
          "user_id": userId, // Use the actual userId parameter instead of hardcoded "24"
        },
      );

      // Add null checks before accessing properties
      if (response['status'] == true &&
          response['data']['otp'] != null) {
        // otpController.text = response['otp'].toString();
        debugPrint("otp : ${response['data']['otp']}");
      } else {
        // Handle case when API doesn't return expected data
        Get.snackbar(
          S.current.error,
          S.current.failed_resend_otp,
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
      isReSendCode.value = false; // Stop loading in all cases
    }
  }




}
