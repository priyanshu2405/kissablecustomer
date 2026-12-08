import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/order_details/order_details_controller.dart';
import 'package:kissable_userapp/app_e_commerce/model/cart_remove_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/cart_update_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/delivery_charge_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/get_my_cart_model.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class CartController extends GetxController {

  // Add this getter to access cart items
  List<CartItem> get cartItems => getMyCartModel.value.data ?? [];

  double get subtotal {
    return cartItems.fold(0, (sum, item) => sum + ((item.price ?? 0) * (item.qty ?? 0)));
  }

  int get totalQuantity {
    return cartItems.fold(0, (sum, item) => sum + (item.qty ?? 0));
  }

  RxBool isMyCart = false.obs;
  RxBool isCartUpdate = false.obs;
  RxBool isCartClear = false.obs;
  RxBool isCartRemove = false.obs;
  Rx<GetMyCartModel> getMyCartModel = GetMyCartModel().obs;
  Rx<CartUpdateModel> cartUpdateModel = CartUpdateModel().obs;
  Rx<CartRemoveModel> cartRemoveModel = CartRemoveModel().obs;
  Rx<GetDeliveryChargeModel> getDeliveryChargeModel = GetDeliveryChargeModel().obs;

  Future<void> getMyCart() async {
    try {
      isMyCart.value = true;

      final response = await ApiService.post(
        endpoint: 'my-cart',
        body: {},
      );

      final data = GetMyCartModel.fromJson(response);
      getMyCartModel.value = data;

    } catch (e) {
      Get.snackbar(
        S.current.error,
        "$e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      debugPrint('Error fetching categories: $e');
    } finally {
      isMyCart.value = false;
    }
  }




  Future<void> getDeliveryCharge() async {
    try {
      isMyCart.value = true;

      final response = await ApiService.post(
        endpoint: 'delivery-charge',
        body: {},
      );

      final data = GetDeliveryChargeModel.fromJson(response);
      getDeliveryChargeModel.value = data;

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isMyCart.value = false;
    }
  }

  Future<void> cartUpdate(int id,int qty) async {
    try {
      isMyCart.value = true;

      final response = await ApiService.post(
        endpoint: 'cart-update',
        body: {
          "id": id,
          "qty":qty
        },
      );

      debugPrint("Response: $response");

      final data = CartUpdateModel.fromJson(response);
      cartUpdateModel.value = data;

      debugPrint("Cart items length: ${cartUpdateModel.value.data?.length ?? 0}");

      if (response['status'] == true) {
        debugPrint("status : ${response['status']}");
        getMyCart();
        // Get.to(() => MyCartScreen());
      }

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isMyCart.value = false;
    }
  }

  final OrderDetailsController controller = Get.put(OrderDetailsController());

  Future<void> cartClear() async {
    try {
      isCartClear.value = true;

      final response = await ApiService.post(
        endpoint: 'cart-clear',
        body: {},
      );

      if (response['status'] == true) {
        debugPrint("status : ${response['status']}");
        controller.couponController.clear();
        // Get.offAll(() => MainView(option: BottomNavigationOption.shopping));
      }

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isCartClear.value = false;
    }
  }


  Future<void> cartRemove(int id) async {
    try {
      isCartRemove.value = true;

      final response = await ApiService.post(
        endpoint: 'cart-remove',
        body: {
          "id": id,
        },
      );

      debugPrint("Response: $response");

      final data = CartRemoveModel.fromJson(response);
      cartRemoveModel.value = data;

      debugPrint("Cart items length: ${cartRemoveModel.value.data?.length ?? 0}");

      if (response['status'] == true) {
        debugPrint("status : ${response['status']}");
        getMyCart();
        // Get.to(() => ProductsScreen());
      }

    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isCartRemove.value = false;
    }
  }



}