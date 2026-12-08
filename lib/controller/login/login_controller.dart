
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kissable_userapp/firebase_api/firebase_api.dart';
import 'package:kissable_userapp/services/api_message_string_file.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/features/auth/otp_verification/otp_verification_view.dart';
import 'package:kissable_userapp/src/features/auth/select_location/select_location_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/helper.dart';
import 'package:kissable_userapp/src/utils/utils.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final Utils utils = Utils();
  final errorText = RxString("");
  var isLoading = false.obs;
  var isShowing = false.obs;
  final _box = GetStorage();


  final AuthController authController = Get.put(AuthController());



  String? validatePassword(String? value) {
    if (value == null) {
      return null;
    } else if (value.isEmpty) {
      return "Please enter password!";
    } else {
      return null;
    }
  }

  Future<void> loginUser(
      BuildContext context,
      GlobalKey<FormState> loginFormKey,
      ) async {
    if (loginFormKey.currentState!.validate()) {
      // Check if email is empty
      if (emailController.text.isEmpty) {
        // showSnackbar('Please enter your email', context);
        showSnackbar(S.current.please_enter_your_email, context);
        return;
      }

      // Check if email is valid
      if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(emailController.text)) {
        // showSnackbar('Please enter a valid email address.', context);
        showSnackbar(S.current.please_enter_valid_email, context);
        return;
      }

      // Check if password is valid
      String? passwordError = validatePassword(passwordController.text);
      if (passwordError != null) {
        showSnackbar(passwordError, context);
        return;
      }
      loginApi();
    }
  }


  Future<void> loginApi() async {
    isLoading.value = true; // Start loading
    final notificationService = NotificationService();
    await notificationService.initialize();
    var fcmToken = ''.obs;
    fcmToken.value = _box.read('fcm_token') ?? '';

    debugPrint("device token : ${fcmToken.value}");

    var body = {
    "email": emailController.text,
    "password": passwordController.text,
      "device_token":fcmToken.value,
    };
    debugPrint("body : $body");
    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'login',
        body: body,
      );

      // Fix: Access user data from 'data' instead of 'user'
      debugPrint("id: ${response['data']["id"]}");
      debugPrint("email: ${response['data']["email"]}");
      debugPrint("token: ${response['data']["access_token"]}");

      debugPrint("otp verify =====>${response["data"]["otp_verify"]}");

      if(response["data"]["otp_verify"] == 0){
        Get.snackbar(
          S.current.message,
          ApiMessageStringFile.getApiErrorMessage("${response["message"]}"),
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
        Get.to(() => OtpVerificationView(emailId: emailController.text, userId: '${response['data']["id"]}',));
        isLoading.value = false;
      } else {
        if (response['status'] == true) {
          await authController.storeUserData(
            accessToken: response["data"]["access_token"],
            id: response['data']["id"].toString(),
            email: response['data']["email"],
          );
          /// todo : user app
          Get.to(SelectLocationView());


          /// todo : e-commerce App
          // Get.to(() => SubscriptionPackagesScreen());
        }
      }

    } catch (e) {
      debugPrint("Error in createUser: $e");
      Get.snackbar(
        S.current.error,
        ApiMessageStringFile.getApiErrorMessage("$e"),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false; // Stop loading in all cases
    }
  }




  @override
  void onClose() {
    /// todo : 10/06 change code
    // emailController.dispose();
    // passwordController.dispose();
    super.onClose();
  }
}