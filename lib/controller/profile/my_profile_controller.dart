import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/model/profile/get_profile_model.dart';
import 'package:kissable_userapp/services/api_message_string_file.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/auth/login/login_view.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class MyProfileController extends GetxController {
  var isLoading = false.obs;
  var isDeleteLoading = false.obs;
  var error = ''.obs;
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  Rx<GetProfileModel> profileData = GetProfileModel().obs;

  Future<void> getProfile() async {
    try {
      isLoading.value = true;
      error.value = '';

      final response = await ApiService.post(endpoint: 'profile', isShow: false, body: {});

      // Convert the entire response to GetPackageModel (not each item)
      final packageModel = GetProfileModel.fromJson(response);

      // Store the single GetPackageModel instance
      profileData.value = packageModel;
      debugPrint("name===>${profileData.value.data?.name}");
      debugPrint("id===>${profileData.value.data?.id}");
      nameCtrl.text = profileData.value.data?.name??'';
      emailCtrl.text = profileData.value.data?.email??'';
      phoneCtrl.text = profileData.value.data?.displayPhone ?? '';
    } catch (e) {
      debugPrint('Error fetching packages: $e');
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  var isEditProfile = false.obs;

  Future<void> editProfile() async {
    isEditProfile.value = true; // Start loading
    final phone = phoneCtrl.text.trim();
    var body = {
      "name":nameCtrl.text,
      "email":emailCtrl.text,
      if (phone.isNotEmpty) "phone_no": phone,
    };
    debugPrint("body : $body");
    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'edit_profile',
        body: body,
      );

      debugPrint("otp: ${response['message']}");
      if (response['status'] == true) {
        Get.to(()=>MainView(option: BottomNavigationOption.myProfile));
        getProfile();
        debugPrint("message : ${response['message']}");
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
      isEditProfile.value = false; // Stop loading in all cases
    }
  }


  Future<void> deleteAccount() async {
    isDeleteLoading.value = true; // Start loading

    try {
      final response = await ApiService.post(
        endpoint: 'delete_account',
        body: {},
      );

      debugPrint("message: ${response['message']}");
      if (response['success'] == true) {
        Get.offAll(() => LoginView());
        Get.snackbar(
          "success",
          "${response['message']}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.black.withOpacity(0.8),
          colorText: Colors.white,
        );
      }


    } catch (e) {
      debugPrint("Error in resendOtp: $e"); // Updated error message
      Get.snackbar(
        S.current.error,
        "$e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isDeleteLoading.value = false; // Stop loading in all cases
    }
  }
  @override
  void onClose() {
    // Clean up resources when controller is disposed
    super.onClose();
  }
}
