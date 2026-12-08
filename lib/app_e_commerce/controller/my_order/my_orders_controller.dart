import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/model/my_orders_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class MyOrdersController extends GetxController {

  RxBool isMyOrders = false.obs;
  Rx<GetMyOrdersModel> getMyOrdersModel = GetMyOrdersModel().obs;
  Future<void> getMyOrders() async {
    try {
      isMyOrders.value = true;

      final response = await ApiService.post(
        endpoint: 'my-orders',
        body: {},
      );

      final data = GetMyOrdersModel.fromJson(response);
      getMyOrdersModel.value = data;
      debugPrint("length : ${getMyOrdersModel.value.data?.length}");

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isMyOrders.value = false;
    }
  }





}