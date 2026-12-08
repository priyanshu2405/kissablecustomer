import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/model/add_to_cart_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/product_details_model.dart';
import 'package:kissable_userapp/app_e_commerce/screen/cart/my_cart_screen.dart';
import 'package:kissable_userapp/services/api_service.dart';

class ProductsDetailsController extends GetxController{

  RxInt currentImageIndex = 0.obs;
  RxInt orderQuantity = 1.obs;
  RxBool isFavorite = false.obs;

  RxBool isProductDetails = false.obs;
  RxBool isAddToCart = false.obs;

  final List<String> productImages = [
    'assets/images/product_iamge.png',
    'assets/images/Rectangle 554.png',
  ];

  // final List<RelatedProduct> relatedProducts = [
  //   RelatedProduct(
  //     name: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
  //     price: 100,
  //     originalPrice: 150,
  //     imageUrl: 'assets/images/Rectangle 553.png',
  //     isFavorite: false,
  //   ),
  //   RelatedProduct(
  //     name: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
  //     price: 100,
  //     originalPrice: 150,
  //     imageUrl: 'assets/images/Rectangle 557.png',
  //     isFavorite: false,
  //   ),
  //   RelatedProduct(
  //     name: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
  //     price: 100,
  //     originalPrice: 150,
  //     imageUrl: 'assets/images/Rectangle 554.png',
  //     isFavorite: false,
  //   ),
  //   RelatedProduct(
  //     name: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
  //     price: 100,
  //     originalPrice: 150,
  //     imageUrl: 'assets/images/Rectangle 557.png',
  //     isFavorite: false,
  //   ),
  // ];

  Rx<GetProductDetailsModel> getProductDetailsModel = GetProductDetailsModel().obs;
  Rx<AddToCartModel> addToCartModel = AddToCartModel().obs;


  Future<void> getProductDetails(int productId) async {
    try {
      isProductDetails.value = true;

      final response = await ApiService.post(
        endpoint: 'product-details/$productId',
        isShow: false,
        body: {},
      );

      final data = GetProductDetailsModel.fromJson(response);
      getProductDetailsModel.value = data;


      debugPrint("Categories length: ${getProductDetailsModel.value.data?.id??0}");
    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isProductDetails.value = false;
    }
  }


  Future<void> addToCart() async {
    try {
      isAddToCart.value = true;

      String offerPrice = "${getProductDetailsModel.value.data?.oferPrice ?? ''}";
      String price = getProductDetailsModel.value.data?.price ?? '';
      String finalPrice = '';

      if(getProductDetailsModel.value.data?.oferPrice == null ||
          getProductDetailsModel.value.data?.oferPrice == 0){
        finalPrice = price;
      }else{
        finalPrice = offerPrice;
      }

      var body = {
        "id": "${getProductDetailsModel.value.data?.id ?? ''}",
        "name" : getProductDetailsModel.value.data?.name ?? '',
        "price" : finalPrice,
        "qty": "${orderQuantity.value}",
        "image": getProductDetailsModel.value.data?.image ?? ''
      };

      debugPrint("body : $body");

      final response = await ApiService.post(
        endpoint: 'add-to-cart',
        isShow: false,
        body: body,
      );

      debugPrint("Response: $response");

      final data = AddToCartModel.fromJson(response);
      addToCartModel.value = data;

      debugPrint("Cart items length: ${addToCartModel.value.data?.length ?? 0}");

      if (response['status'] == true) {
        Get.to(() => MyCartScreen());
      }

    } catch (e) {
      debugPrint('Error adding to cart: $e');
    } finally {
      isAddToCart.value = false;
    }
  }
}
