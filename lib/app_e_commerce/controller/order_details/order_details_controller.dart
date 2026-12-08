import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/model/coupon_apply_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class OrderDetailsController extends GetxController {
  final TextEditingController couponController = TextEditingController();

  RxBool isCouponApply = false.obs;

  final formKey = GlobalKey<FormState>();

  Rx<CouponApplyModel> couponApplyModel = CouponApplyModel().obs;

  Future<void> couponApply(String subtotal) async {
    try {
      isCouponApply.value = true;

      var body = {
        "coupon":couponController.text,
        "subtotal":subtotal
      };
      debugPrint("body : $body");
      final response = await ApiService.post(
        endpoint: 'coupon-apply',
        body: body,
        isShow: true,
      );

      debugPrint("Response: $response");

      final data = CouponApplyModel.fromJson(response);
      couponApplyModel.value = data;



      if (response['status'] == "success") {
        debugPrint("status : ${response['status']}");
        debugPrint("Cart items length: ${couponApplyModel.value.discountAmount}");
        // Get.to(() => MyCartScreen());
      }else {
        // Handle false status
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to place order",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }

    } catch (e) {
      debugPrint('Error fetching categories: $e');
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red, colorText: Colors.white);

    } finally {
      isCouponApply.value = false;
    }
  }


}

