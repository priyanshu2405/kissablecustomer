import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/services/api_message_string_file.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/utils.dart';

class ContactUsController extends GetxController {
   final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
    final messageController = TextEditingController();
   final Utils utils = Utils();
   final formKey = GlobalKey<FormState>();
   var isLoading = false.obs;

   Future<void> contactUs1() async {
     isLoading.value = true; // Start loading
     var body = {
       "name" :    fullNameController.text,
       "email" :   emailController.text,
       "phone" :   phoneController.text,
       "message" : messageController.text
     };

     debugPrint("body : $body");
     try {
       final response = await ApiService.post(
         isShow: true,
         endpoint: 'contact-us',
         body: body,
       );

       if (response['status'] == true) {
         Get.to(()=>MainView(option: BottomNavigationOption.home));
       }
       fullNameController.clear();
       emailController.clear();
       phoneController.clear();
       messageController.clear();

     } catch (e) {
       debugPrint("Error in : $e");
       Get.snackbar(
         S.current.error,
         "$e",
         snackPosition: SnackPosition.TOP,
         backgroundColor: Colors.red.withOpacity(0.8),
         colorText: Colors.white,
       );
     } finally {
       isLoading.value = false; // Stop loading in all cases
     }
   }

   Future<void> contactUs() async {
     isLoading.value = true;

     var body = {
       "name": fullNameController.text,
       "email": emailController.text,
       "phone": phoneController.text,
       "message": messageController.text,
     };

     try {
       final response = await ApiService.post(
         isShow: false,
         endpoint: 'contact-us',
         body: body,
       );

       if (response['status'] == true) {
         // Success message
         debugPrint("message : ${ApiMessageStringFile.getApiErrorMessage(response['message'] ?? "Contact request submitted successfully")}");
         Get.snackbar(
           S.current.success,
           ApiMessageStringFile.getApiErrorMessage(response['message'] ?? "Contact request submitted successfully"),
           snackPosition: SnackPosition.TOP,
           backgroundColor: const Color(0xFFF45197),
           colorText: Colors.white,
           duration: const Duration(seconds: 2),
         );

         // Clear fields
         fullNameController.clear();
         emailController.clear();
         phoneController.clear();
         messageController.clear();

         // Clear validation errors
         formKey.currentState?.reset();

         Get.off(() => MainView(option: BottomNavigationOption.home));
       }
     } catch (e) {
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
