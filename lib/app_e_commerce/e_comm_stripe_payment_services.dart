import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:kissable_userapp/app_e_commerce/controller/checkout/checkout_controller.dart';
import 'package:kissable_userapp/constant/key_constants.dart';



class ECommerceStripePaymentService extends GetxController {
  Map<String, dynamic>? paymentIntent;
  // late final HomeRepository _homeRepository = Get.find<HomeRepository>();
  final CheckoutController checkoutController = Get.put(CheckoutController());

  /// Call this to start the payment process
  Future<void> buyNow(
      BuildContext context,
      dynamic discount,
      String couponName,
      //String amount,
      Map<String, dynamic>? newPaymentIntent, {
        String? userId,
        String? packageId,
        String? useWalletAmount,

      }) async {
    debugPrint(paymentIntent?['amount']);
    try {
      paymentIntent = newPaymentIntent; //await createPaymentIntent(amount, "USD");
      if (paymentIntent == null ||
          !paymentIntent!.containsKey('client_secret')) {
        log("❌ Failed to create PaymentIntent.");
        return;
      }

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          customFlow: false,
          paymentIntentClientSecret: paymentIntent?['client_secret'],
          merchantDisplayName: 'Demo Store',
          style: ThemeMode.dark,
          billingDetailsCollectionConfiguration:
          BillingDetailsCollectionConfiguration(
            name: CollectionMode.always,
            phone: CollectionMode.always,
            email: CollectionMode.always,
          ),
        ),
      );

      await displayPaymentSheet(
        context , discount,couponName/*userId: userId, packageId: packageId,useWalletAmount: useWalletAmount*/,
      );
    } catch (e, stackTrace) {
      log("❌ buyNow() error: $e", stackTrace: stackTrace);
      showSnackBar(context, "Something went wrong. Try again.");
    }
  }



  /// Show the payment sheet
  Future<void> displayPaymentSheet(
      BuildContext context,
      dynamic discount,
      String? couponName,
      /*  String? userId,
        String? packageId,
        String? useWalletAmount,*/
      ) async {
    try {
      await Stripe.instance.presentPaymentSheet();
      paymentIntent = await checkStripePaymentStatus(paymentIntent?['id']);
      update();
      final transactionId = paymentIntent?['id'];
      final amount = paymentIntent?['amount'];
      final currency = paymentIntent?['currency'];
      final status = paymentIntent?['status'];

      log("✅ Payment successful");
      log("📌 Transaction ID: ${paymentIntent?['id']} $transactionId");
      log("💰 Amount: $amount $currency");
      log("💰 status: $status");
      log("🧩 coupon: $couponName");


      // checkoutController.placeOrderApi(paymentIntent?['id'],status, discount,coupon??"");
      checkoutController.placeOrderApi(
        paymentIntent?['id']?.toString() ?? "",
        status?.toString() ?? "",
        couponName ?? "",
        discount?.toString() ?? "0",

      );
      // processData(_homeRepository.checkPaymentStatus(paymentIntentId: paymentIntent?['id'], status: status), onSuccess: (data) {
      //
      //   Navigator.push(
      //     Get.context!,
      //     MaterialPageRoute(builder: (_) => PaymentSuccessView(
      //       transactionId: data['payment_intent_id'],
      //       message: data['message'],
      //       paymentStatus: data['payment_status'],
      //     )),
      //   );
      // },onFailure: (data) {
      //   showErrorMessage(
      //     context: Get.context!,
      //     title: 'Error',
      //     content: data.message ?? "",
      //   );
      // });

      // await savePaymentDetails(packageId: packageId, userId: userId, context);

      // update();
    } on StripeException catch (e) {
      log("❌ StripeException: ${e.error.message}");
      // showSnackBar(context, "${e.error.localizedMessage}");
    } catch (e) {
      log("❌ Unexpected error: $e");
      //   showSnackBar(context, "❌ Unexpected error occurred.");
    } finally {
      debugPrint("Status::->> $paymentIntent");
      paymentIntent = null;
      update();
    }
  }

  Future<void> checkPaymentStatus() async{

  }

  void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.black87),
    );
  }

  Future<Map<String, dynamic>> checkStripePaymentStatus(
      String paymentIntentId,
      ) async {
    final response = await http.get(
      Uri.parse('https://api.stripe.com/v1/payment_intents/$paymentIntentId'),
      headers: {
        'Authorization': 'Bearer $secretKey',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
    );
    final data = jsonDecode(response.body);
    debugPrint("data--> $data");
    return data;
  }

  void safeCloseDialogOrSnackbar() {
    if (Get.isSnackbarOpen) {
      try {
        Get.closeCurrentSnackbar();
      } catch (e) {
        // Ignore already disposed snackbar
      }
    }

    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}
