import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/model/booking_agreement/booking_agreement_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class BookingAgreementController extends GetxController {

  RxBool isBookingAgreement = false.obs;
  Rx<GetBookingAgreementModel> getBookingAgreementModel = GetBookingAgreementModel().obs;
  Future<void> getBookingAgreement() async {
    try {
      isBookingAgreement.value = true;


      // debugPrint("bookingId : $bookingId");
      final response = await ApiService.post(
        endpoint: 'booking_agreement',
        isShow: false,
        body: {},
      );

      final data = GetBookingAgreementModel.fromJson(response);
      getBookingAgreementModel.value = data;
      debugPrint("id : ${data.data?.id}");


    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isBookingAgreement.value = false;
    }
  }
}
