import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/booking_agreement/booking_agreement_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/main/home/agreement_waiver/agreement_waiver_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class AgreementDetailsView extends StatefulWidget {
  final int bookingId;
  final int hostId;
  final String totalPrice;
  final String tipAmount;

  const AgreementDetailsView({
    super.key,
    required this.bookingId,
    required this.hostId,
    required this.totalPrice, required this.tipAmount,
  });

  @override
  State<AgreementDetailsView> createState() => _AgreementDetailsViewState();
}

class _AgreementDetailsViewState extends State<AgreementDetailsView> {
  final BookingAgreementController controller = Get.put(
    BookingAgreementController(),
  );

  @override
  void initState() {
    controller.getBookingAgreement();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.agreement_to_waiver,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: BottomPersistenceButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) => AgreementWaiverView(
                    bookingId: widget.bookingId,
                    hostId: widget.hostId,
                    totalPrice: widget.totalPrice,
                    tipAmount: widget.tipAmount,
                  ),
            ),
          );
        },
        label: S.current.next.toUpperCase(),
      ),
      body: Obx(() {
        return controller.isBookingAgreement.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gap(14),
                    // CommonText.medium(
                    //   "Liability waiver and hold harmless agreement",
                    //   size: 14,
                    // ),
                    // Gap(6),
                    CommonText.regular(
                      controller.getBookingAgreementModel.value.data?.description??'',
                      maxLines: null, // allow full text
                      textAlign: TextAlign.justify, // optional: clean alignment
                      size: 12,
                      color: context.colorScheme.onInverseSurface,
                    ),
                  ],
                ),
              ),
            );
      }),
    );
  }
}
