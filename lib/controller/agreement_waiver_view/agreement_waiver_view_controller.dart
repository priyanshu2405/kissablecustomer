import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/stripe_payment_services.dart';
import 'package:kissable_userapp/src/utils/utils.dart';

class AgreementWaiverViewController extends GetxController {
  RxBool isCheck = false.obs;
  RxBool isStoreAgreement = false.obs;
  RxBool isUploading = false.obs;
  final formKey = GlobalKey<FormState>();
  final Utils utils = Utils();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController cityTownController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController petNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController breedController = TextEditingController();
  final TextEditingController healthIssuesController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  StripePaymentService get stripePaymentService =>
      Get.find<StripePaymentService>();
  String signatureUrl = '';

  Future<void> storeAgreement(
    BuildContext context,
    int bookingId,
    int hostId,
    String totalPrice,
      {String? tipAmount}
  ) async {
    isStoreAgreement.value = true;

    var body = {
      "booking_id": bookingId,
      "your_name": nameController.text,
      "residence": cityTownController.text,
      "phone": phoneController.text,
      // "pet_name": petNameController.text,
      // "age": ageController.text,
      // "breed": breedController.text,
      // "health": healthIssuesController.text,
      "email": emailController.text,
      "agree": isCheck.value,
      "signature": signatureUrl,
    };

    debugPrint("body 1 : $body");
    try {
      final response = await ApiService.post(
        isShow: true,
        showSuccess: false,
        endpoint: 'store_agreement',
        body: body,
      );

      debugPrint("message: ${response['message']}");
      if (response['status'] == true) {
        stripePaymentService.buyNow(
          context,
          totalPrice,
          bookingId: bookingId,
          hostId: hostId,
          tipAmount: tipAmount,
        );
        debugPrint("message : ${response['message']}");
      }
    } catch (e) {
      debugPrint("Error in resendOtp: $e"); // Updated error message
    } finally {
      isStoreAgreement.value = false; // Stop loading in all cases
    }
  }

  void clearAgreementForm() {
    nameController.clear();
    cityTownController.clear();
    phoneController.clear();
    petNameController.clear();
    ageController.clear();
    breedController.clear();
    healthIssuesController.clear();
    emailController.clear();
    signatureUrl = '';
    isCheck.value = false; // reset checkbox
  }

  Future<Map<String, dynamic>> savePaymentDetails(
    Map<String, dynamic> body,
  ) async {
    try {
      debugPrint("body : $body");
      final response = await ApiService.post(endpoint: 'pay_now', body: body);

      debugPrint("otp: ${response['message']}");
      clearAgreementForm();
      return response;
    } catch (e) {
      debugPrint("Error in : $e");
      Get.snackbar(
        S.current.error,
        "Error in : $e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      return {'status': false, 'message': 'Exception occurred'};
    } finally {}
  }
}
