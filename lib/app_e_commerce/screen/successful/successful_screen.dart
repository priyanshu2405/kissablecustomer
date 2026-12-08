import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kissable_userapp/app_e_commerce/controller/successful/successful_controller.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class SuccessfulScreen extends StatefulWidget {
  final int orderAmount;
  final String orderId;
  final String paymentType;
  final String transactionTime;
  final String customerName;
  const SuccessfulScreen({super.key, required this.orderAmount, required this.orderId, required this.paymentType, required this.transactionTime, required this.customerName});

  @override
  State<SuccessfulScreen> createState() => _SuccessfulScreenState();
}

class _SuccessfulScreenState extends State<SuccessfulScreen> {

  final SuccessfulController successfulController = Get.put(SuccessfulController());
  String orderConfirmationMessage(Object customerName) {
    return Intl.message(
      'Congrats $customerName! Your order with KissableK9Care is confirmed. Details sent to your email.',
      name: 'order_confirmation_message',
      args: [customerName],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        titleText: S.current.successful,
        backIcon: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            Gap(40),

            // Step 3 - Confirmation
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText.medium(
                    'Step 3',
                    size: 14,
                    color: Color(0xFFFF4C9F),
                  ),
                  Gap(8),
                  CommonText.semiBold(
                    S.current.confirmation,
                    size: 16,
                    color: context.colorScheme.onSurface,
                  ),
                ],
              ),
            ),

            Gap(50),

            // Receipt Icon
            Center(
              child: Container(
                   height: 100,
                width: 100,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colorScheme.onSecondaryFixed,
                ),
                child: SvgImageFromAsset(AppIcons.paymentSuccess),
              ),
            ),

            Gap(30),

            // Success Message
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  CommonText.medium(
                    S.current.order_placed,
                    size: 15,
                    color: context.colorScheme.onSurface,
                    textAlign: TextAlign.center,
                  ),
                  Gap(13),
                  CommonText.regular(
                    S.current.order_confirmation_message(
                        widget.customerName
                    ),
                    size: 14,
                    color: context.colorScheme.onInverseSurface,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),


            Gap(60),

            // Order Details Card
            Column(
              children: [
                _buildDetailRow(
                  context,
                  S.current.amount,
                  "\$${widget.orderAmount.toString()}",
                ),
                Gap(16),
                // Divider(height: 1, color: Colors.grey.shade200),
                Gap(16),
                _buildDetailRow(
                  context,
                  S.current.order_id,
                  widget.orderId,
                ),
                Gap(16),
                // Divider(height: 1, color: Colors.grey.shade200),
                Gap(16),
                _buildDetailRow(
                  context,
                  S.current.payment_type,
                  widget.paymentType,
                ),
                Gap(16),
                // Divider(height: 1, color: Colors.grey.shade200),
                Gap(16),
                _buildDetailRow(
                  context,
                  S.current.transaction_time,
                  formatTransactionDate(widget.transactionTime),
                ),
              ],
            ),


          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        child: SizedBox(
          height: 50, // 👈 control the height
          width: double.infinity, // 👈 make it full width but not full screen
          child: PrimaryButton(
            onPressed: () {
             // Get.to(()=>EMyBookingsScreen());
             // Get.to(()=>ECommerceMainView(option: BottomNavigationOption1.myBookings,));
             //  Get.to(() => MainView(option: BottomNavigationOption.shopping));
            },
            label: S.current.continue_shopping,
            fontSize: 16,
            backgroundColor: const Color(0xFFFF4C9F),
          ),
        ),
      ),

    );
  }
  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:16.0),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 180,
            child: CommonText.regular(
              label,
              size: 14,
              color: context.colorScheme.onSurface,
            ),
          ),
          CommonText.medium(
            ':',
            size: 14,
            color: context.colorScheme.onSurface,
          ),
          Spacer(),
          CommonText.regular(
            value,
            size: 14,
            color: context.colorScheme.onSurface,
          ),
        ],
      ),
    );
  }

  String formatTransactionDate(String dateTimeString) {
    try {
      // Parse string to DateTime
      DateTime dateTime = DateTime.parse(dateTimeString).toLocal();

      // Format output (You can change pattern as needed)
      return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
    } catch (e) {
      return dateTimeString; // fallback
    }
  }

}
