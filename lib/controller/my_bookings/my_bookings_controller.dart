import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/model/get_booking_details/get_booking_details_model.dart';
import 'package:kissable_userapp/model/my_booking/get_my_booking_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class MyBookingsController extends GetxController {
  var isMyBooking = false.obs;
  var isBookingDetails = false.obs;
  TextEditingController tipController = TextEditingController();

  Rx<GetMyBookingModel> getMyBookingModel = GetMyBookingModel().obs;
  Rx<GetBookingDetailsModel> getBookingDetailsModel =
      GetBookingDetailsModel().obs;

  Future<void> getMyBooking() async {
    try {
      isMyBooking.value = true;

      final response = await ApiService.post(
        endpoint: 'my_booking',
        isShow: false, body: {},
      );

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetMyBookingModel.fromJson(response);

      // Store the single GetPackageModel instance
      getMyBookingModel.value = data;
      debugPrint("length : ${getMyBookingModel.value.data?.length ?? ""}");
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isMyBooking.value = false;
    }
  }

  Future<void> getBookingDetails(int bookingId) async {
    try {
      isBookingDetails.value = true;
      debugPrint("bookingId : $bookingId");
      final response = await ApiService.post(
        endpoint: 'booking_details',
        isShow: false,
        body: {"booking_id": bookingId.toString()},
      );

      final data = GetBookingDetailsModel.fromJson(response);

      getBookingDetailsModel.value = data;
      debugPrint("price : ${getBookingDetailsModel.value.data?.price ?? ""}");
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isBookingDetails.value = false;
    }
  }
}
