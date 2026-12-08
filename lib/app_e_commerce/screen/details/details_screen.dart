import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/details/details_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class DetailsScreen extends StatefulWidget {
  final int id;

  const DetailsScreen({super.key, required this.id});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final DetailsController detailsController = Get.put(DetailsController());

  @override
  void initState() {
    detailsController.getMyOrdersDetails(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CommonAppBar(titleText: 'Details', backIcon: true, elevation: 0),
      body: Obx(() {
        var orderInfo = detailsController.getMyOrdersDetailsModel.value.data
            ?.orderInfo;
        var recipient = detailsController.getMyOrdersDetailsModel.value.data?.recipient;
        var shipping = detailsController.getMyOrdersDetailsModel.value.data?.shipping;
        var orderDetails = detailsController.getMyOrdersDetailsModel.value.data?.orderDetails;
        var paymentDetails = detailsController.getMyOrdersDetailsModel.value.data?.paymentDetails;


        return detailsController.isMyOrdersDetails.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Order Information Section
                _buildInfoRow(S.current.order_no, '${orderInfo?.orderNo}'),
                Gap(12),
                _buildInfoRow(
                    S.current.customer_name, '${orderInfo?.userName}'),
                Gap(12),
                _buildInfoRow(S.current.placed_on, '${orderInfo?.placedOn}'),
                // Gap(12),
                // _buildInfoRow(
                //   'Delivery date and time',
                //   'Sept 25, 2025  10.00 AM',
                // ),
                Gap(12),
                _buildInfoRow(
                    S.current.order_amount, '${orderInfo?.orderAmount}'),
                Gap(12),
                _buildInfoRow(
                    S.current.order_status, '${orderInfo?.orderStatus}'),
                Gap(24),

                Divider(color: Color(0xff5B5B5B), thickness: 1),
                Gap(24),
                CommonText.medium(
                  S.current.billing_address,
                  size: 15,
                  color: context.colorScheme.onSurface,
                ),
                Gap(12),
                CommonText.regular(
                  recipient?.firstName ?? '',
                  size: 13,
                  color: context.colorScheme.onInverseSurface,
                ),
                Gap(4),
                CommonText.regular(
                  '${recipient?.address ?? ''}, ${recipient?.streetAddress ??
                      ''}, ${recipient?.apartment ?? ''},',
                  size: 13,
                  color: context.colorScheme.onInverseSurface,
                ),
                Gap(4),
                CommonText.regular(
                  '${recipient?.city ?? ''}, ${recipient?.province ??
                      ''}, ${recipient?.postcode ?? ''}',
                  size: 13,
                  color: context.colorScheme.onInverseSurface,
                ),
                Gap(4),
                CommonText.regular(
                  recipient?.email ?? '',
                  size: 13,
                  color: context.colorScheme.onInverseSurface,
                ),
                Gap(4),
                CommonText.regular(
                  recipient?.phone ?? '',
                  size: 13,
                  color: context.colorScheme.onInverseSurface,
                ),


                /// todo : shipping address
                shipping == null?SizedBox():Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(20),
                    Divider(color: Color(0xff5B5B5B), thickness: 1),
                    Gap(24),
                    CommonText.medium(
                      S.current.shipping_address,
                      size: 15,
                      color: context.colorScheme.onSurface,
                    ),
                    Gap(12),
                    CommonText.regular(
                      shipping.shipFirstName ?? '',
                      size: 13,
                      color: context.colorScheme.onInverseSurface,
                    ),
                    Gap(4),
                    CommonText.regular(
                      '${shipping.shipAddress ?? ''}, ${shipping.shipStreetAddress ??
                          ''}, ${shipping.shipApartment ?? ''},',
                      size: 13,
                      color: context.colorScheme.onInverseSurface,
                    ),
                    Gap(4),
                    CommonText.regular(
                      '${shipping.shipCity ?? ''}, ${shipping.shipProvince ??
                          ''}, ${shipping.shipPostcode ?? ''}',
                      size: 13,
                      color: context.colorScheme.onInverseSurface,
                    ),
                    Gap(4),
                    CommonText.regular(
                      shipping.shipEmail ?? '',
                      size: 13,
                      color: context.colorScheme.onInverseSurface,
                    ),
                    Gap(4),
                    CommonText.regular(
                      shipping.shipPhone ?? '',
                      size: 13,
                      color: context.colorScheme.onInverseSurface,
                    ),
                  ],
                ),

                Gap(15),
                Divider(color: Color(0xff5B5B5B), thickness: 1),
                Gap(24),

                CommonText.medium(
                  S.current.order_details,
                  size: 15,
                  color: context.colorScheme.onSurface,
                ),
                Gap(16),

                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: orderDetails?.length ?? 0,
                  separatorBuilder: (context, index) => Gap(16),
                  itemBuilder: (context, index) {
                    return _buildOrderItem(index);
                  },
                ),

                // Gap(10),
                Divider(color: Color(0xff5B5B5B), thickness: 1),
                Gap(24),
                // Payment Details Section
                CommonText.medium(
                  S.current.payment_details,
                  size: 15,
                  color: context.colorScheme.onSurface,
                ),
                Gap(16),
                _buildPaymentRow(S.current.payment_type, paymentDetails?.paymentType??""),
                Gap(12),
                _buildPaymentRow(S.current.subtotal, paymentDetails?.subtotal??""),
                // Gap(12),
                // _buildPaymentRow(S.current.delivery_charges, '\$ 0'),
                Gap(12),
                _buildPaymentRow(S.current.discount, paymentDetails?.discount??""),

                Gap(12),
                _buildPaymentRow(S.current.delivery_charges, "\$${paymentDetails?.deliveryCharge??""}"),
                Gap(12),
                _buildPaymentRow(S.current.total_amount, paymentDetails?.totalAmount??'', isBold: true),
                Gap(60),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isStatus = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: CommonText.regular(
            label,
            size: 13,
            color: context.colorScheme.onSurface,
          ),
        ),
        CommonText.regular(':', size: 14, color: Colors.black87),
        Gap(16),
        Expanded(
          flex: 2,
          child: CommonText.regular(
            value,
            size: 13,
            color:
            isStatus
                ? context.colorScheme.primary
                : context.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildOrderItem(int index) {
    return Obx(() {
      var orderDetails = detailsController.getMyOrdersDetailsModel.value.data?.orderDetails?[index];
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(4),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                orderDetails?.image??'',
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
          ),
          Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText.regular(
                  orderDetails?.name??'',
                  size: 13,
                  color: context.colorScheme.onSurface,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                // Gap(4),
                // CommonText.semiBold(
                //   "\$${orderDetails?.subtotal.toString()??""}",
                //   size: 13,
                //   color: context.colorScheme.onSurface,
                // ),
                // Gap(4),
                CommonText.regular(
                  '\$${orderDetails?.price??''}x ${orderDetails?.qty??''}',
                  size: 13,
                  color: context.colorScheme.onSurface,
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildPaymentRow(String label, String value, {bool isBold = false}) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 150,
          child:
          isBold
              ? CommonText.medium(
            label,
            size: 15,
            color: context.colorScheme.onSurface,
          )
              : CommonText.regular(
            label,
            size: 12,
            color: context.colorScheme.onSurface,
          ),
        ),

        CommonText.regular(':', size: 14, color: Colors.black87),
        Spacer(),
        isBold
            ? CommonText.semiBold(
          value,
          size: 15,
          color: context.colorScheme.onSurface,
        )
            : CommonText.regular(
          value,
          size: 12,
          color: context.colorScheme.onSurface,
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
