import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/cart/cart_controller.dart';
import 'package:kissable_userapp/app_e_commerce/controller/order_details/order_details_controller.dart';
import 'package:kissable_userapp/app_e_commerce/model/get_my_cart_model.dart';
import 'package:kissable_userapp/app_e_commerce/screen/checkout/checkout_screen.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  final OrderDetailsController controller = Get.put(OrderDetailsController());
  final CartController cartController = Get.put(CartController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.couponApplyModel.value.discountAmount = null;
      controller.couponController.clear();
      cartController.getMyCart();
      cartController.getDeliveryCharge();
    });
    super.initState();
  }
  double parseAmount(String? value) {
    if (value == null || value.isEmpty) return 0;
    // Remove commas and parse
    return double.tryParse(value.replaceAll(',', '')) ?? 0;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        titleText: S.current.order_details,
        backIcon: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Obx(() {
            if (cartController.isMyCart.value) {
              return Center(child: CircularProgressIndicator());
            }

            final data = cartController.getMyCartModel.value.data;

            if (data == null || data.isEmpty) {
              return Center(
                child: CommonText.regular(
                  'Your cart is empty',
                  size: 16,
                  color: Colors.grey,
                ),
              );
            }
            return Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(16),
                    // Order Items
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      itemCount: data.length,
                      separatorBuilder: (context, index) => Gap(16),
                      itemBuilder: (context, index) {
                        return _buildOrderItem(data[index]);
                      },
                    ),
                    Gap(24),

                    // Items Count and Total
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Obx(() {
                            return CommonText.regular(
                              '${cartController.totalQuantity} ${S.current.items_count}',
                              size: 13,
                              color: context.colorScheme.onSurface,
                            );
                          }),
                          CommonText.regular(
                            cartController.getMyCartModel.value.total ?? "",
                            size: 13,
                            color: context.colorScheme.onSurface,
                          ),
                        ],
                      ),
                    ),
                    Gap(24),

                    // Coupon Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText.regular(
                            S.current.enter_coupon_code,
                            size: 12,
                            color: context.colorScheme.onSurface,
                          ),
                          Gap(12),
                          Form(
                            key: controller.formKey,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    textInputAction: TextInputAction.done,
                                    controller: controller.couponController,
                                    decoration: InputDecoration(
                                      hintText: S.current.enter_coupon_code,
                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade400,
                                        fontSize: 14,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(3),
                                        borderSide: BorderSide(
                                          color: Colors.grey.shade300,
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(3),
                                        borderSide: BorderSide(
                                          color: Colors.grey.shade300,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(3),
                                        borderSide: BorderSide(
                                          color: Color(0xFFEC407A),
                                        ),
                                      ),

                                      // contentPadding: EdgeInsets.symmetric(
                                      //   horizontal: 16,
                                      //   vertical: 16,
                                      // ),
                                    ),

                                  ),
                                ),
                                Gap(12),
                                SizedBox(
                                  height: 45,
                                  child: Obx(() {
                                    return ElevatedButton(
                                      onPressed: () {
                                        if (controller.formKey.currentState
                                            ?.validate() == true) {
                                          controller.couponApply(
                                              cartController.getMyCartModel
                                                  .value.total ?? "");
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFFEC407A),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              3),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 14,
                                        ),
                                      ),
                                      child:
                                      controller.isCouponApply.value
                                          ? Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      )
                                          : CommonText.semiBold(
                                        S.current.apply_coupon_title,
                                        size: 12,
                                        color: Colors.white,
                                      ),
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(80),
                  ],
                ),
              ),
            );
          }),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildOrderItem(CartItem item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 75,
          height: 75,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(3),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: Image.network(
              item.image ?? "",
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: Icon(Icons.image, color: Colors.grey),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ),
        Gap(16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText.regular(
                item.name ?? '',
                size: 12,
                color: context.colorScheme.onSurface,
                maxLines: 2,
              ),
              Gap(1),
              CommonText.medium(
                '${item.qty} x \$ ${item.price}',
                size: 12,
                color: context.colorScheme.onSurface,
              ),
              Gap(8),
              Container(
                height: 16,
                width: 16,
                // padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xFFFFE4ED),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: CommonText.regular(
                    '${item.qty}',
                    size: 10,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection() {
    final total = parseAmount(cartController.getMyCartModel.value.total);
    final deliveryCharge = parseAmount(cartController.getMyCartModel.value.deliveryCharge);
    return Obx(() {
      return Container(
        padding: EdgeInsets.all(16),
        // decoration: BoxDecoration(
        //   color: Colors.white,
        //   boxShadow: [
        //     BoxShadow(
        //       color: Colors.grey.shade300,
        //       blurRadius: 10,
        //       offset: Offset(0, -2),
        //     ),
        //   ],
        // ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPriceRow(S.current.subtotal, cartController.subtotal),
            controller.couponApplyModel.value.discountAmount == null
                ? SizedBox()
                : Gap(12),
            // _buildPriceRow(S.current.delivery_charge, cartController.getDeliveryChargeModel.value.data?.amount??""),
            Gap(5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText.regular(
                S.current.delivery_charge,
                size: 13,
                color: context.colorScheme.onSurface,
              ),
              CommonText.regular(
                '\$${cartController.getDeliveryChargeModel.value.data?.amount??""}',
                size: 13,
                color: context.colorScheme.onSurface,
              ),
            ],
          ),
            Gap(12),
            controller.couponApplyModel.value.discountAmount == null
                ? SizedBox()
                : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText.regular(
                  S.current.discount_amount,
                  size: 13,
                  color: context.colorScheme.onSurface,
                ),
                CommonText.regular(
                  '\$${controller.couponApplyModel.value.discountAmount ?? 0}',
                  size: 13,
                  color: context.colorScheme.onSurface,
                ),
              ],
            ),
            Gap(12),
            // Divider(color: Colors.grey.shade300),
            // Gap(12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText.medium(
                  S.current.total,
                  size: 14,
                  color: context.colorScheme.onSurface,
                ),
                CommonText.medium(
                  controller.couponApplyModel.value.discountAmount == null
                      ? "\$${total + deliveryCharge}"
                      : "\$${controller.couponApplyModel.value.newTotal ?? 0}",
                  size: 14,
                  color: context.colorScheme.onSurface,
                ),

              ],
            ),
            Gap(30),
            PrimaryButton(
              onPressed: () {
                debugPrint("$total");
                String amount = controller.couponApplyModel.value.discountAmount == null
                    ? "\$${total + deliveryCharge}"
                    : ("\$${controller.couponApplyModel.value.newTotal ?? 0}").toString();
                debugPrint("amount : $amount");
                debugPrint("couponController : ${controller.couponController.text}");
                Get.to(() => CheckoutScreen(discount: controller.couponApplyModel.value.discountAmount,amount: amount,couponName: controller.couponController.text,));
              },
              label: S.current.continue_title,
              fontSize: 16,
            ),
            Gap(30),
          ],
        ),
      );
    });
  }

  Widget _buildPriceRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText.regular(
          label,
          size: 13,
          color: context.colorScheme.onSurface,
        ),
        CommonText.regular(
          '\$${amount.toStringAsFixed(amount == 0 ? 0 : 0)}',
          size: 13,
          color: context.colorScheme.onSurface,
        ),
      ],
    );
  }


}
