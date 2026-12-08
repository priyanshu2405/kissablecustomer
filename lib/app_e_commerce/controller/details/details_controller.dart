import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/model/my_orders_details_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class DetailsController extends GetxController{

  RxBool isMyOrdersDetails = false.obs;
  Rx<GetMyOrdersDetailsModel> getMyOrdersDetailsModel = GetMyOrdersDetailsModel().obs;


  Future<void> getMyOrdersDetails(int id) async {
    try {
      isMyOrdersDetails.value = true;

      final response = await ApiService.post(
        endpoint: 'my-orders-details/$id',
        body: {},
      );

      final data = GetMyOrdersDetailsModel.fromJson(response);
      getMyOrdersDetailsModel.value = data;
      debugPrint("length : ${getMyOrdersDetailsModel.value.data?.orderInfo}");

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isMyOrdersDetails.value = false;
    }
  }
}