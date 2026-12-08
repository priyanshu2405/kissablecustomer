import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/model/rating/get_rating_model.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';

class RatingController extends GetxController {

  var isLoading = false.obs;
  var isGetRatting = false.obs;
  RxDouble currentRating = 0.0.obs; // Initialize with default rating
  Rx<GetRatingModel> getRatingModel = GetRatingModel().obs;

  Future<void> ratingAdd(String bookingId,String hostId) async {
    isLoading.value = true;

    var  body = {
      "booking_id" : bookingId,
      "host_id" : hostId,
      "rating" : currentRating.value.toString(),
      "comment" : "Contrary to popular belief, Lorem Ipsum is not simply random text."
    };
    debugPrint("body : $body");
    try {
      final response = await ApiService.post(
          isShow: true,
          endpoint: 'rating',
          body:  body
      );


      debugPrint("Status: ${response['status']}");

      if (response['status'] == true) {
        Get.to(()=>MainView(option: BottomNavigationOption.home));
        currentRating.value = 0.0;
      }

    } catch (e) {
      debugPrint("Error in createUser: $e");
    } finally {
      isLoading.value = false; // Stop loading in all cases
    }
  }

  Future<void> getRating(String bookingId) async {
    isGetRatting.value = true;

    var  body = {
      "booking_id" : bookingId,
    };
    debugPrint("body : $body");
    try {
      final response = await ApiService.post(
          // isShow: true,
          endpoint: 'get_rating',
          body:  body
      );


      debugPrint("Status: ${response['status']}");

      if (response['status'] == true) {
        final data = GetRatingModel.fromJson(response);
        getRatingModel.value = data;
        debugPrint("id : ${data.data?.id}");
      }

    } catch (e) {
      debugPrint("Error in createUser: $e");
    } finally {
      isGetRatting.value = false; // Stop loading in all cases
    }
  }






}
