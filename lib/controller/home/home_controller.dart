import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/model/user_home_data/user_home_data_model.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

/*class HomeController extends GetxController {
  final TextEditingController addressController = TextEditingController();
  Rx<GetUserHomeDataModel> getUserHomeDataModel = GetUserHomeDataModel().obs;

  var isUserHomeData = false.obs;

  Future<void> getUserHomeData(String latitude, String longitude) async {
    try {
      isUserHomeData.value = true;

      final response = await ApiService.post(
        endpoint: 'user_home_data',
        isShow: false,
        body: {
          "latitude": latitude,
          "longitude": longitude,
          //    "pagenumber" : 1,   // optional, by default take 1
          //    "limit" : 12         // optional, by default take 10
        },
      );

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetUserHomeDataModel.fromJson(response);

      // Store the single GetPackageModel instance
      getUserHomeDataModel.value = data;
      debugPrint("length : ${getUserHomeDataModel.value.data?.length ?? ""}");
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isUserHomeData.value = false;
    }
  }
}*/




class HomeController extends GetxController {
  final TextEditingController addressController = TextEditingController();
  Rx<GetUserHomeDataModel> getUserHomeDataModel = GetUserHomeDataModel().obs;

  var isUserHomeData = false.obs;
  var isLoadingMore = false.obs;
  var hasMoreData = true.obs;
  var currentPage = 1.obs;
  final int limit = 10; // Items per page

  // Store current location for pagination
  String? currentLatitude;
  String? currentLongitude;

  Future<void> getUserHomeData(String latitude, String longitude, {bool isRefresh = true}) async {
    try {
      // If it's a refresh (new location or pull-to-refresh), reset pagination
      if (isRefresh) {
        currentPage.value = 1;
        hasMoreData.value = true;
        currentLatitude = latitude;
        currentLongitude = longitude;
        isUserHomeData.value = true;
      } else {
        // Loading more data
        if (!hasMoreData.value || isLoadingMore.value) return;
        isLoadingMore.value = true;
      }

      var body = {
        "latitude": latitude,
        "longitude": longitude,
        "pagenumber": currentPage.value,
        "limit": limit,
      };
      debugPrint("body : $body");
      final response = await ApiService.post(
        endpoint: 'user_home_data',
        isShow: false,
        body: body,
      );

      final data = GetUserHomeDataModel.fromJson(response);

      if (isRefresh) {
        // Replace data for refresh
        getUserHomeDataModel.value = data;
      } else {
        // Append data for pagination
        if (data.data != null && data.data!.isNotEmpty) {
          List<dynamic> existingData = getUserHomeDataModel.value.data ?? [];
          List<Datum> newData = [...existingData, ...data.data!];

          // Create new model with combined data
          getUserHomeDataModel.value = GetUserHomeDataModel(
            data: newData,
            // Copy other properties from the original model if any
          );
        }
      }

      // Check if there's more data
      if (data.data == null || data.data!.length < limit) {
        hasMoreData.value = false;
      } else {
        currentPage.value++;
      }

      debugPrint("Page: ${currentPage.value - 1}, Total items: ${getUserHomeDataModel.value.data?.length ?? 0}");
    } catch (e) {
      debugPrint('Error fetching data: $e');
      Get.snackbar(
        S.current.error,
        "$e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isUserHomeData.value = false;
      isLoadingMore.value = false;
    }
  }

  // Method to load more data
  Future<void> loadMoreData() async {
    if (currentLatitude != null &&
        currentLongitude != null &&
        hasMoreData.value &&
        !isLoadingMore.value &&
        !isUserHomeData.value) {
      await getUserHomeData(currentLatitude!, currentLongitude!, isRefresh: false);
    }
  }

  // Method to refresh data
  Future<void> refreshData() async {
    if (currentLatitude != null && currentLongitude != null) {
      await getUserHomeData(currentLatitude!, currentLongitude!, isRefresh: true);
    }
  }
}