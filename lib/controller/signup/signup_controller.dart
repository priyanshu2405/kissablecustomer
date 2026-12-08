

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/auth/otp_verification/otp_verification_view.dart';
import 'package:kissable_userapp/src/utils/utils.dart';

class SignUpController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final Utils utils = Utils();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();


  RxBool isAcceptTerms = false.obs;
  RxBool isAgree = false.obs;

  var isLoading = false.obs;

  Future<void> createUser() async {
    isLoading.value = true;

    final phone = phoneController.text.trim();
    var  body =  {
      "name":firstNameController.text,
      "last_name":lastNameController.text,
      "email":emailController.text,
      if (phone.isNotEmpty) "phone_no": phone,
      "password":passwordController.text,
      "confirm_password":confirmPasswordController.text,
      "terms": isAcceptTerms.value,    // false, true
      "agree":isAgree.value  // false, true
    };
    debugPrint("body : $body");
    try {
      final response = await ApiService.post(
          isShow: true,
          endpoint: 'register',
          body:  body
      );

      debugPrint("Status: ${response['status']}");
      debugPrint("Message: ${response['message']}");
      debugPrint("id: ${response['data']["id"]}");
      if (response['status'] == true) {
        Get.offAll(() => OtpVerificationView(emailId: emailController.text, userId: response['data']["id"].toString(),));
      }

    } catch (e) {
      debugPrint("Error in createUser: $e");


    } finally {
      isLoading.value = false; // Stop loading in all cases
    }
  }



  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
