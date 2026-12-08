import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/model/packages_all_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/packages_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/stripe_subscription_payment_api_model.dart';
import 'package:kissable_userapp/app_e_commerce/screen/subscription_packages/payment_web_view.dart';
import 'package:kissable_userapp/services/api_service.dart';

class SubscriptionPackagesController extends GetxController{

  int currentIndex = 0;




  RxBool isPackagesAll = false.obs;
  RxBool isPackages = false.obs;
  RxBool isPaymentApi = false.obs;
  RxBool isCancelPaymentApi = false.obs;
  Rx<GetPackagesAllModel> getPackagesAllModel = GetPackagesAllModel().obs;
  Rx<GetPackagesModel> getPackagesModel = GetPackagesModel().obs;
  Rx<StripeSubscriptionPaymentApiModel> paymentApiModel = StripeSubscriptionPaymentApiModel().obs;

  RxInt selectedTypeIndex = 0.obs;


  Future<void> getPackagesAll() async {
    try {
      isPackagesAll.value = true;

      final response = await ApiService.post(
        endpoint: 'packages-all',
        body: {},
      );

      final data = GetPackagesAllModel.fromJson(response);
      getPackagesAllModel.value = data;
      debugPrint("length : ${getPackagesAllModel.value.data?.length}");

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isPackagesAll.value = false;
    }
  }

  Future<void> getPackages(int type) async {
    try {
      isPackages.value = true;

      final response = await ApiService.post(
        endpoint: 'packages/$type',
        body: {},
      );

      final data = GetPackagesModel.fromJson(response);
      getPackagesModel.value = data;
      debugPrint("length : ${getPackagesModel.value.data?.length}");

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isPackages.value = false;
    }
  }



  // Future<void> paymentApi(int id) async {
  //   try {
  //     isPaymentApi.value = true;
  //
  //     final response = await ApiService.post(
  //       endpoint: 'stripe-subscription-payment-api',
  //       body: {
  //         "plan_id":id
  //       },
  //     );
  //
  //     final data = StripeSubscriptionPaymentApiModel.fromJson(response);
  //     paymentApiModel.value = data;
  //     debugPrint("length : ${paymentApiModel.value.url}");
  //
  //   } catch (e) {
  //     debugPrint('Error fetching categories: $e');
  //   } finally {
  //     isPaymentApi.value = false;
  //   }
  // }

  Future<void> paymentApi(int id, BuildContext context) async {
    try {
      isPaymentApi.value = true;

      var body = {
        "plan_id": id
      };
      debugPrint("body : $body");
      final response = await ApiService.post(
        endpoint: 'stripe-subscription-payment-api',
        body: body,
      );

      final data = StripeSubscriptionPaymentApiModel.fromJson(response);
      paymentApiModel.value = data;
      debugPrint("URL: ${paymentApiModel.value.url}");

      // Open WebView
      if (paymentApiModel.value.url != null && paymentApiModel.value.url!.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaymentWebView(url: paymentApiModel.value.url!),
          ),
        );
      }

    } catch (e) {
      debugPrint('Error fetching payment URL: $e');
    } finally {
      isPaymentApi.value = false;
    }
  }


  Future<void> cancelPaymentApi(int id) async {
    try {
      isCancelPaymentApi.value = true;

      var body = {
        "plan_id": id
      };
      debugPrint("body : $body");
      final response = await ApiService.post(
        endpoint: 'cancel-stripe-subscription-payment-api',
        body: body,
      );

      if (response['status'] == true) {
        debugPrint("message : ${response['message']}");
        // getPackages(id);
        Get.snackbar(
          "Message",
          "${response["message"]}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Color(0xFFF45197),
          colorText: Colors.white,
        );
      }

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isCancelPaymentApi.value = false;
    }
  }


}
// Model class for subscription package
class SubscriptionPackage {
  final String name;
  final String amount;
  final String duration;
  final List<String> features;

  SubscriptionPackage({
    required this.name,
    required this.amount,
    required this.duration,
    required this.features,
  });
}