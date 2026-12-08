import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/order_details/order_details_controller.dart';
import 'package:kissable_userapp/app_e_commerce/controller/products/products_details_controller.dart';
import 'package:kissable_userapp/app_e_commerce/e_comm_stripe_payment_services.dart';
import 'package:kissable_userapp/app_e_commerce/screen/successful/successful_screen.dart';
import 'package:kissable_userapp/model/profile/get_profile_model.dart';
import 'package:kissable_userapp/services/api_service.dart';





class CheckoutController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // billing address
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController streetAddressController = TextEditingController();
  final TextEditingController apartmentController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController postcodeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  // shipping address
  final TextEditingController shippingFullNameController = TextEditingController();
  final TextEditingController shippingAddressController = TextEditingController();
  final TextEditingController shippingStreetAddressController = TextEditingController();
  final TextEditingController shippingApartmentController = TextEditingController();
  final TextEditingController shippingCityController = TextEditingController();
  final TextEditingController shippingStateController = TextEditingController();
  final TextEditingController shippingPostcodeController = TextEditingController();
  final TextEditingController shippingEmailController = TextEditingController();
  final TextEditingController shippingPhoneController = TextEditingController();

  final TextEditingController orderNotesController = TextEditingController();

  ECommerceStripePaymentService get stripePaymentService =>
      Get.find<ECommerceStripePaymentService>();
  final OrderDetailsController controller = Get.put(OrderDetailsController());
  final ProductsDetailsController productsDetailsController = Get.put(
    ProductsDetailsController(),
  );

  RxBool isBillingSameAsShipping = false.obs;

  RxBool saveInformation = false.obs;
  RxBool isStripeIntentApi = false.obs;
  Rx<GetProfileModel> profileData = GetProfileModel().obs;
  // Changed to store the full payment intent Map
  Map<String, dynamic> paymentIntent = {};


  Future<void> stripeIntentApi(dynamic discount, String amount,String couponName) async {
    debugPrint("amount : $amount");
    debugPrint("couponName : $couponName");
    try {
      isStripeIntentApi.value = true;

      // Remove non-numeric characters (like $) and parse
      String cleanedAmount = amount.replaceAll(RegExp(r'[^0-9.]'), '');
      int amountInCents = ((double.tryParse(cleanedAmount) ?? 0)).toInt();

      var body = {
        "amount": amountInCents, // send numeric value in cents
      };
      debugPrint("body : $body");

      final response = await ApiService.post(
        endpoint: 'intent-placeOrder',
        body: body,
        isShow: true,
        showSuccess: false,
      );

      debugPrint("Response: $response");

      if (response['status'] != true) {
        throw "Invalid API response: $response";
      }

      final data = response['data'];
      if (data == null || data['payment_intent'] == null) {
        throw "payment_intent missing in response: $response";
      }

      paymentIntent = Map<String, dynamic>.from(data['payment_intent']);
      stripePaymentService.buyNow(Get.context!, discount, couponName,paymentIntent);
    } catch (e) {
      debugPrint('Error fetching payment intent: $e');
    } finally {
      isStripeIntentApi.value = false;
    }
  }

  // Future<void> placeOrderApi1(
  //   String paymentIntentId,
  //   String status,
  //   dynamic discount,
  // ) async {
  //   try {
  //     isStripeIntentApi.value = true;
  //
  //     var body = {
  //       "first_name": fullNameController.text,
  //       "last_name": "",
  //       "address": addressController.text,
  //       "street_address": streetAddressController.text,
  //       "apt": apartmentController.text,
  //       "city": cityController.text,
  //       "province": stateController.text,
  //       "postcode": postcodeController.text,
  //       "email": emailController.text,
  //       "phone": phoneController.text,
  //       "note": orderNotesController.text,
  //       "payment_intent_id": paymentIntentId,
  //       "status": status,
  //       "discount": discount,
  //     };
  //     debugPrint("body : ${body}");
  //     final response = await ApiService.post(
  //       endpoint: 'placeOrder',
  //       body: body,
  //     );
  //
  //     debugPrint("Response: $response");
  //
  //     if (response['status'] == true) {
  //       Get.to(
  //         () => SuccessfulScreen(
  //           orderAmount: response['total_amt'],
  //           orderId: response["order_id"],
  //           paymentType: response['payment_type'],
  //           transactionTime: response['date'],
  //           customerName: response['user_name'],
  //         ),
  //       );
  //     }
  //   } catch (e) {
  //     debugPrint('Error placing order: $e');
  //   } finally {
  //     isStripeIntentApi.value = false;
  //   }
  // }

  Future<void> placeOrderApi(
    String paymentIntentId,
    String status,
    String? couponName,
    dynamic discount,
  ) async {
    Map<String, dynamic> body = {};
    try {
      isStripeIntentApi.value = true;

      body = {
        "first_name": fullNameController.text,
        "last_name": "",
        "address": addressController.text,
        "street_address": streetAddressController.text,
        "apt": apartmentController.text,
        "city": cityController.text,
        "province": stateController.text,
        "postcode": postcodeController.text,
        "email": emailController.text,
        "phone": phoneController.text,

        "ship_first_name": shippingFullNameController.text,
        "ship_last_name": "",
        "ship_address": shippingAddressController.text,
        "ship_street_address": shippingStreetAddressController.text,
        "ship_apt": shippingApartmentController.text,
        "ship_city": shippingCityController.text,
        "ship_province": shippingStateController.text,
        "ship_postcode":shippingPostcodeController.text,
        "ship_email": shippingEmailController.text,
        "ship_phone": shippingPhoneController.text,

        "note": orderNotesController.text,
        "payment_intent_id": paymentIntentId,
        "status": status,
        "discount": discount,
        "coupon": couponName??"",
      };

      debugPrint("coupon : $couponName");

      debugPrint("body : $body");

      final response = await ApiService.post(
        endpoint: 'placeOrder',
        body: body,
        isShow: true, // Show error messages
        showSuccess: true, // Show success messages
      );

      debugPrint("Response: $response");

      // Check if response is successful
      if (response['status'] == true) {
        Get.to(
          () => SuccessfulScreen(
            orderAmount: response['total_amt'],
            orderId: response["order_id"],
            paymentType: response['payment_type'],
            transactionTime: response['date'],
            customerName: response['user_name'],
          ),
        );
      } else {
        // Handle false status
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to place order",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } on ApiException catch (e) {
      debugPrint('API Error: ${e.message}');
      // Error is already shown by ApiService
    } catch (e) {
      debugPrint('Error placing order: $e');
      Get.snackbar(
        "Error",
        "An unexpected error occurred",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      body.clear(); // ✅ Clear body after use
      controller.couponController.clear();
      productsDetailsController.orderQuantity.value = 1;
      isStripeIntentApi.value = false;
    }
  }

  var isLoading = false.obs;
  Future<void> getProfile() async {
    try {
      isLoading.value = true;


      final response = await ApiService.post(endpoint: 'profile', isShow: false, body: {});

      // Convert the entire response to GetPackageModel (not each item)
      final packageModel = GetProfileModel.fromJson(response);

      // Store the single GetPackageModel instance
      profileData.value = packageModel;
      debugPrint("name===>${profileData.value.data?.name}");
      debugPrint("id===>${profileData.value.data?.id}");
      populateFields();
    } catch (e) {
      debugPrint('Error fetching packages: $e');

    } finally {
      isLoading.value = false;
    }
  }

  void populateFields() {
    var billingAddress = profileData.value.data?.billingAddress;
    var shippingAddressData = profileData.value.data?.shippingAddress;

    debugPrint("Billing Address Data: ${billingAddress?.firstName}");
    debugPrint("Shipping Address Data: ${shippingAddressData?.shipFirstName}");

    // Use WidgetsBinding to ensure we update after the frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Populate billing fields
      if (billingAddress != null) {
        fullNameController.text = billingAddress.firstName ?? "";
        addressController.text = billingAddress.address ?? "";
        streetAddressController.text = billingAddress.streetAddress ?? "";
        apartmentController.text = billingAddress.apartment ?? "";
        cityController.text = billingAddress.city ?? "";
        stateController.text = billingAddress.province ?? "";
        postcodeController.text = billingAddress.postcode ?? "";
        emailController.text = billingAddress.email ?? "";
        phoneController.text = billingAddress.phone ?? "";
      }

      // Populate shipping fields
      if (shippingAddressData != null) {
        shippingFullNameController.text = shippingAddressData.shipFirstName ?? "";
        shippingAddressController.text = shippingAddressData.shipAddress ?? "";
        shippingStreetAddressController.text = shippingAddressData.shipStreetAddress ?? "";
        shippingApartmentController.text = shippingAddressData.shipApartment ?? "";
        shippingCityController.text = shippingAddressData.shipCity ?? "";
        shippingStateController.text = shippingAddressData.shipProvince ?? "";
        shippingPostcodeController.text = shippingAddressData.shipPostcode ?? "";
        shippingEmailController.text = shippingAddressData.shipEmail ?? "";
        shippingPhoneController.text = shippingAddressData.shipPhone ?? "";
      }

      debugPrint("Controllers populated - fullName: ${fullNameController.text}");

    });
  }
}
