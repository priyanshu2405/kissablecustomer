import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/cart/cart_controller.dart';
import 'package:kissable_userapp/app_e_commerce/model/get_my_cart_model.dart';
import 'package:kissable_userapp/app_e_commerce/screen/order_details/order_details_screen.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';


class MyCartScreen extends StatefulWidget {
  const MyCartScreen({super.key});

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {

  final CartController cartController = Get.put(CartController());

  @override
  void initState() {
    // TODO: implement initState

    WidgetsBinding.instance.addPostFrameCallback((_) {
      cartController.getMyCart();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        titleText: S.current.my_cart,
        backIcon: false,
        elevation: 0,
        leading: InkWell(onTap: () {
          Get.back();
        }, child: Icon(Icons.close),),
        action: [
          InkWell(
            onTap: () {
              // Cart action
              cartController.cartClear();
            },
            child: CommonText.medium(
              S.current.clear_cart,
              size: 14,
              color: context.colorScheme.secondary,
              maxLines: 2,
            ),
          ),
          Gap(10),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Obx(() {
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

                  return ListView.separated(
                    padding: EdgeInsets.all(16),
                    itemCount: data.length,
                    separatorBuilder: (context, index) =>
                        Divider(
                          height: 40,
                          color: context.colorScheme.inverseSurface,
                          thickness: 2,
                          indent: 5,
                          endIndent: 5,
                        ),
                    itemBuilder: (context, index) {
                      return _buildCartItem(data[index], index);
                    },
                  );
                }),
              ),
              _buildBottomSection(),
            ],
          ),
          Obx(() {
            if (cartController.isCartClear.value) {
              return Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        Gap(16),
                        CommonText.medium(
                          'Clearing cart...',
                          size: 16,
                          color: context.colorScheme.onSurface,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
            return SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item, int index) {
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
                item.name ?? "",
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
              Gap(5),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (item.qty != null && item.qty! > 1) {
                          item.qty = item.qty! - 1;
                          cartController.cartUpdate(item.productId??0, item.qty!);
                        } else {
                          cartController.cartRemove(item.productId??0);
                        }
                      });
                    },
                    child: Container(
                      width: 17,
                      height: 17,
                      decoration: BoxDecoration(
                        color: Color(0xFFEC407A),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(Icons.remove, color: Colors.white, size: 10),
                    ),
                  ),

                  Gap(10),
                  CommonText.regular(
                    item.qty?.toString() ?? '0',
                    size: 11,
                    color: context.colorScheme.onSurface,
                  ),
                  Gap(10),
                  GestureDetector(
                    onTap: () {
                      int totalQty = item.totalQty ?? 0;
                      debugPrint("totalQty : $totalQty");
                      if (totalQty > 1) {
                        // controller.orderQuantity.value++;
                        setState(() {
                          item.qty = (item.qty ?? 0) + 1;
                          cartController.cartUpdate(item.productId??0, item.qty!);
                        });
                      }
                    },
                    child: Container(
                      width: 17,
                      height: 17,
                      decoration: BoxDecoration(
                        color: Color(0xFFEC407A),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(Icons.add, color: Colors.white, size: 10),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText.medium(
                  S.current.subtotal,
                  size: 15,
                  color: context.colorScheme.onSurface,
                ),
                CommonText.medium(
                  '\$${cartController.subtotal.toStringAsFixed(0)}',
                  size: 15,
                  color: context.colorScheme.onSurface,
                ),
              ],
            ),
            Gap(16),
            // // if (cartController.subtotal < 200)
            // CommonText.regular(
            //   '${S.current.top_up_your_order_by} \$ ${(cartController.subtotal).toStringAsFixed(0)} ${S.current
            //       .to_qualify_free_shipping}',
            //   size: 13,
            //   color: context.colorScheme.inversePrimary,
            //   maxLines: 2,
            // ),
            // // else
            // Gap(4),
            // CommonText.regular(
            //   S.current.free_delivery_qualify,
            //   size: 13,
            //   color: context.colorScheme.inversePrimary,
            // ),
            Gap(22),
            PrimaryButton(
              onPressed: () {
                // Get.offAll(() => MainView(option: BottomNavigationOption.shopping));
              },
              label: S.current.add_items,
              fontSize: 16,
            ),
            if (cartController.subtotal > 0) ...[
              Gap(12),
              OutlinedButton(
                onPressed: () {
                  Get.to(() => OrderDetailsScreen());
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Color(0xFFEC407A), width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: CommonText.semiBold(
                  S.current.proceed_to_checkout,
                  size: 18,
                  color: Color(0xFFEC407A),
                ),
              ),
            ],
            Gap(30),
          ],
        );
      }),
    );
  }
}
