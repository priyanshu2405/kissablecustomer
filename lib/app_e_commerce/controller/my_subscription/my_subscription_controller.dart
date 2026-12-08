import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/model/subscription_list_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class MySubscriptionController extends GetxController {
  RxBool isSubscriptionList = false.obs;
  Rx<GetSubscriptionListModel> getSubscriptionListModel = GetSubscriptionListModel().obs;

  Future<void> subscriptionList() async {
    try {
      isSubscriptionList.value = true;

      final response = await ApiService.post(
        endpoint: 'subscription-list', body: {},
      );

      final data = GetSubscriptionListModel.fromJson(response);
      getSubscriptionListModel.value = data;
      debugPrint("length : ${getSubscriptionListModel.value.data?.length}");

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isSubscriptionList.value = false;
    }
  }

}