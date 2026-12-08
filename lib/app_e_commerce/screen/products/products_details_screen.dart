import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kissable_userapp/src/features/auth/login/login_view.dart';
import 'package:kissable_userapp/app_e_commerce/controller/products/products_controller.dart';
import 'package:kissable_userapp/app_e_commerce/controller/products/products_details_controller.dart';
import 'package:kissable_userapp/app_e_commerce/model/product_details_model.dart';
import 'package:kissable_userapp/app_e_commerce/screen/cart/my_cart_screen.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class ProductsDetailsScreen extends StatefulWidget {
  final int productId;

  const ProductsDetailsScreen({super.key, required this.productId});

  @override
  State<ProductsDetailsScreen> createState() => _ProductsDetailsScreenState();
}

class _ProductsDetailsScreenState extends State<ProductsDetailsScreen> {
  final ProductsDetailsController controller = Get.put(
    ProductsDetailsController(),
  );
  final ProductsController productsController = Get.put(ProductsController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getProductDetails(widget.productId);
      controller.orderQuantity.value = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        titleText: S.current.details,
        backIcon: true,
        elevation: 0,
        action: [
          Obx(() {
            final auth = Get.find<AuthController>();
            if (!auth.isLoggedIn.value) return SizedBox.shrink();
            return Row(
              children: [
                InkWell(
                  onTap: () {
                    Get.to(() => MyCartScreen());
                  },
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    color: context.colorScheme.secondary,
                  ),
                ),
                Gap(10),
              ],
            );
          }),
        ],
      ),
      body: Obx(() {
        return controller.isProductDetails.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildImageSection(),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Title
                            CommonText.medium(
                              controller
                                      .getProductDetailsModel
                                      .value
                                      .data
                                      ?.name ??
                                  "",
                              size: 14,
                              color: context.colorScheme.onSurface,
                              maxLines: 2,
                            ),
                            Gap(16),
                            Row(
                              children: [
                                CommonText.medium(
                                  S.current.availability,
                                  size: 12,
                                  color: context.colorScheme.onSurface,
                                ),
                                Gap(12),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: context.colorScheme.primary,
                                    ),
                                    borderRadius: BorderRadius.circular(1),
                                  ),
                                  child: CommonText.medium(
                                    controller
                                            .getProductDetailsModel
                                            .value
                                            .data
                                            ?.availability ??
                                        "",
                                    size: 12,
                                    color: context.colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            Gap(16),

                            // Price Section
                            Row(
                              children: [
                                (controller
                                                .getProductDetailsModel
                                                .value
                                                .data
                                                ?.oferPrice ==
                                            null ||
                                        controller
                                                .getProductDetailsModel
                                                .value
                                                .data
                                                ?.oferPrice ==
                                            0)
                                    ? CommonText.bold(
                                      '\$ ${controller.getProductDetailsModel.value.data?.price ?? ""}',
                                      size: 16,
                                      color: context.colorScheme.onSurface,
                                    )
                                    : CommonText.bold(
                                      '\$ ${controller.getProductDetailsModel.value.data?.oferPrice ?? ""}',
                                      size: 16,
                                      color: context.colorScheme.onSurface,
                                    ),
                                Gap(8),
                                (controller
                                                .getProductDetailsModel
                                                .value
                                                .data
                                                ?.oferPrice ==
                                            null ||
                                        controller
                                                .getProductDetailsModel
                                                .value
                                                .data
                                                ?.oferPrice ==
                                            0)
                                    ? SizedBox()
                                    : CommonText.regular(
                                      '\$${controller.getProductDetailsModel.value.data?.price ?? ""}',
                                      size: 12,
                                      color: context.colorScheme.outline,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                Gap(8),
                                controller
                                            .getProductDetailsModel
                                            .value
                                            .data
                                            ?.discount ==
                                        "0"
                                    ? SizedBox()
                                    : Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: context.colorScheme.primary,
                                        borderRadius: BorderRadius.circular(1),
                                      ),
                                      child: CommonText.semiBold(
                                        '${controller.getProductDetailsModel.value.data?.discount}%',
                                        size: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                              ],
                            ),
                            Gap(16),

                            // // Minimum Order Quantity
                            // CommonText.regular(
                            //   '${S.current.minimum_order_quantity} : ${controller.getProductDetailsModel.value.data?.totalQty}',
                            //   size: 12,
                            //   color: context.colorScheme.onSurface,
                            // ),
                            // Gap(16),
                            Row(
                              children: [
                                CommonText.regular(
                                  S.current.order_quantity,
                                  size: 12,
                                  color: context.colorScheme.onSurface,
                                ),
                                Gap(16),
                                _buildQuantityControls(),
                              ],
                            ),
                            // Gap(20),

                            // Payment Methods
                            // _buildPaymentMethods(),
                            Gap(24),

                            // Description
                            CommonText.semiBold(
                              S.current.description,
                              size: 16,
                              color: context.colorScheme.onSurface,
                            ),
                            Gap(5),
                            Html(
                              data: controller.getProductDetailsModel.value.data?.description??"",// or your raw HTML string
                              style: {
                                "body": Style(
                                  fontSize: FontSize(13),
                                  color: context.colorScheme.onSurface,
                                ),
                                "strong": Style(
                                  fontWeight: FontWeight.bold,
                                ),
                                "li": Style(
                                  padding: HtmlPaddings.only(bottom: 6),
                                ),
                              },
                            ),
                            // Gap(5),
                            // CommonText.regular(
                            //   controller.getProductDetailsModel.value.data?.description ?? "",
                            //   size: 13,
                            //   color: context.colorScheme.onSurface,
                            //   height: 1.5,
                            // ),
                            Gap(24),

                            // Add to Cart Button
                            // PrimaryButton(
                            //   onPressed: () {
                            //     Get.to(() => MyCartScreen());
                            //   },
                            //   label: S.current.add_to_cart,
                            //   fontSize: 16,
                            // ),
                            Obx(() {
                              int totalQty =
                                  controller
                                      .getProductDetailsModel
                                      .value
                                      .data
                                      ?.totalQty ??
                                  0;

                              bool isOutOfStock = totalQty <= 0;

                              return PrimaryButton(
                                isLoading: controller.isAddToCart.value,
                                onPressed:
                                    isOutOfStock
                                        ? null // Disable button
                                        : () {
                                          final token = (GetStorage().read('access_token') ?? '').toString().trim();
                                          if (token.isEmpty) {
                                            Get.to(() => LoginView());
                                            return;
                                          }
                                          controller.addToCart();
                                        },
                                label: S.current.add_to_cart,
                                fontSize: 16,
                                backgroundColor:
                                    isOutOfStock
                                        ? Colors
                                            .grey // Disabled color
                                        : context
                                            .colorScheme
                                            .primary, // Normal blue
                              );
                            }),
                            Gap(12),


                            // Obx(() {
                            //   int totalQty = controller.getProductDetailsModel.value.data?.totalQty ?? 0;
                            //   bool isOutOfStock = totalQty <= 0;
                            //   bool buyNowCheck = controller.orderQuantity.value < totalQty;
                            //
                            //   // Hide button if out of stock OR can't buy now
                            //   if (isOutOfStock || !buyNowCheck) {
                            //     return const SizedBox.shrink(); // hide completely
                            //   }
                            //
                            //   return OutlinedButton(
                            //     onPressed: () {
                            //       int totalQty = controller.getProductDetailsModel.value.data?.totalQty ?? 0;
                            //       print("totalQty : $totalQty");
                            //
                            //       if (controller.orderQuantity.value < totalQty) {
                            //         Get.to(
                            //               () => CheckoutScreen(
                            //             amount: controller.getProductDetailsModel.value.data?.price ?? '',
                            //           ),
                            //         );
                            //       }
                            //     },
                            //     style: OutlinedButton.styleFrom(
                            //       side: BorderSide(
                            //         color: context.colorScheme.primary,
                            //         width: 2,
                            //       ),
                            //       shape: RoundedRectangleBorder(
                            //         borderRadius: BorderRadius.circular(8),
                            //       ),
                            //       minimumSize: const Size(double.infinity, 50),
                            //     ),
                            //     child: CommonText.bold(
                            //       S.current.buy_now,
                            //       size: 16,
                            //       color: context.colorScheme.primary,
                            //     ),
                            //   );
                            // }),

                            Gap(24),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 00.0),
                    child: _buildRelatedProducts(),
                  ),
                  Gap(50),
                ],
              ),
            );
      }),
    );
  }



  Widget _buildImageSection() {
    return Container(
      color: Colors.white,
      child: Obx(() {
        final productDetails = controller.getProductDetailsModel.value;
        final productImages = productDetails.productImages ?? [];
        final hasImages = productImages.isNotEmpty;
        final fallbackImage =
            'https://via.placeholder.com/300x300?text=No+Image'; // placeholder

        return Column(
          children: [
            Container(
              height: 300,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(1),
                border: Border.all(color: context.colorScheme.onPrimaryFixed),
              ),
              child: Stack(
                children: [
                  hasImages
                      ? PageView.builder(
                        itemCount: productImages.length,
                        onPageChanged: (index) {
                          controller.currentImageIndex.value = index;
                        },
                        itemBuilder: (context, index) {
                          final imageUrl = productImages[index].imageUrl ?? '';
                          return Center(
                            child: Image.network(
                              imageUrl.isNotEmpty ? imageUrl : fallbackImage,
                              height: 314,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.network(
                                  fallbackImage,
                                  height: 314,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          );
                        },
                      )
                      : Image.network(
                        (productDetails.data?.image?.isNotEmpty ?? false)
                            ? productDetails.data!.image!
                            : fallbackImage,
                        height: 314,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.network(
                            fallbackImage,
                            height: 314,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                ],
              ),
            ),

            // ✅ Page Indicator
            if (hasImages)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  productImages.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          controller.currentImageIndex.value == index
                              ? context.colorScheme.primary
                              : Colors.grey.shade300,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 16),
          ],
        );
      }),
    );
  }

  Widget _buildQuantityControls() {
    return Obx(() {
      return Row(
        children: [
          GestureDetector(
            onTap: () {
              if (controller.orderQuantity.value > 1) {
                controller.orderQuantity.value--;
              }
            },

            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: context.colorScheme.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(Icons.remove, color: Colors.white, size: 15),
            ),
          ),
          Gap(15),
          CommonText.regular(
            controller.orderQuantity.value.toString(),
            size: 12,
            color: context.colorScheme.onSurface,
          ),
          Gap(15),
          GestureDetector(
            // onTap: () {
            //   controller.orderQuantity.value++;
            // },
            onTap: () {
              int totalQty =
                  controller.getProductDetailsModel.value.data?.totalQty ?? 0;
              debugPrint("totalQty : $totalQty");
              if (controller.orderQuantity.value < totalQty) {
                controller.orderQuantity.value++;
              }
            },
            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: context.colorScheme.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(Icons.add, color: Colors.white, size: 15),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildRelatedProducts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText.bold(
                S.current.related_products,
                size: 16,
                color: Colors.black87,
              ),
            ],
          ),
        ),
        Gap(16),
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount:
                controller
                    .getProductDetailsModel
                    .value
                    .relatedCategory
                    ?.length ??
                0,
            padding: EdgeInsets.only(left: 16),
            itemBuilder: (context, index) {
              return _buildRelatedProductCard(
                controller.getProductDetailsModel.value.relatedCategory![index],
                index,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRelatedProductCard(RelatedProduct product, int index) {
    int totalQty = product.totalQty ?? 0;
    String offerPrice = "${product.oferPrice ?? ''}";
    String price = product.price ?? '';
    String finalPrice = '';

    if (product.oferPrice == null || product.oferPrice == 0) {
      finalPrice = price;
    } else {
      finalPrice = offerPrice;
    }
    bool isOutOfStock = totalQty <= 0;
    return Container(
      width: 170,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        // border: Border.all(color: Colors.grey.shade300),
        // borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: context.colorScheme.secondary,
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(color: context.colorScheme.onPrimaryFixed),
                ),
                child: Image.network(
                  product.image ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 40,
                        color: Colors.grey,
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText.medium(
                  product.name ?? '',
                  size: 12,
                  color: Colors.black87,
                  maxLines: 2,
                ),
                Gap(6),
                Row(
                  children: [
                    product.oferPrice == null
                        ? CommonText.bold(
                          '\$ ${product.price}',
                          size: 16,
                          color: context.colorScheme.onSurface,
                        )
                        : CommonText.bold(
                          '\$ ${product.oferPrice}',
                          size: 16,
                          color: context.colorScheme.onSurface,
                        ),
                    const SizedBox(width: 8),
                    product.oferPrice == null
                        ? SizedBox()
                        : CommonText.medium(
                          '\$ ${product.price}',
                          size: 12,
                          color: context.colorScheme.onInverseSurface,
                          decoration: TextDecoration.lineThrough,
                        ),
                  ],
                ),
                Gap(6),
                Padding(
                  padding: const EdgeInsets.only(right: 50.0),
                  child: PrimaryButton(
                    fontSize: 13,
                    padding: EdgeInsets.symmetric(vertical: 5),
                    onPressed:
                        isOutOfStock
                            ? null // Disable button
                            : () {
                              final token = (GetStorage().read('access_token') ?? '').toString().trim();
                              if (token.isEmpty) {
                                Get.to(() => LoginView());
                                return;
                              }
                              productsController.addToCart(
                                "${product.id}",
                                "${product.name}",
                                finalPrice,
                                "${product.image}",
                                index,
                              );
                            },
                    label: S.current.add_to_cart,
                    backgroundColor:
                        isOutOfStock
                            ? Colors
                                .grey // Disabled color
                            : context.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
