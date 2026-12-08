import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class PaymentSuccessView extends StatelessWidget {
  final String txnId;
  const PaymentSuccessView({super.key, required this.txnId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        backIcon: false,
        leading: InkWell(child: Icon(Icons.close),onTap: () {
          Get.to(()=>MainView(option: BottomNavigationOption.home));
        },),
        title: CommonText.regular(
          // "Successful",
          S.current.successful,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: BottomPersistenceButton(
        onPressed: () {
          Get.to(() => MainView(option: BottomNavigationOption.myBookings));
        },
        label: S.current.go_to_my_bookings.toUpperCase(),
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(58),
            CommonText.regular(
              "${S.current.subscription_id} : $txnId",
              size: 14,
            ),
            Gap(50),
            Container(
              /*   height: 156,
              width: 156,*/
              padding: EdgeInsets.all(32),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.colorScheme.onSecondaryFixed,
              ),
              child: SvgImageFromAsset(AppIcons.paymentSuccess),
            ),
            Gap(42),
            CommonText.medium(
              S.current.payment_completed_successfully,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
