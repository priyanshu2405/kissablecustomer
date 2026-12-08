import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/book_an_appointment_view/book_an_appointment_view_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_list_item_view.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/main/home/agreement_waiver/agreement_details_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class AgreementReviewView extends StatefulWidget {
  final String? name;
  final int? id;
  final int? bookingId;
  final String? imageUrl;
  final double? rating;
  final double? totalHostAdvanceAmount;
  final String? address;
  final dynamic distance;

  const AgreementReviewView({
    super.key,
    this.name,
    this.id,
    this.imageUrl,
    this.rating,
    this.address,
    this.distance,
    this.bookingId, this.totalHostAdvanceAmount,
  });

  @override
  State<AgreementReviewView> createState() => _AgreementReviewViewState();
}

class _AgreementReviewViewState extends State<AgreementReviewView> {
  final BookAnAppointmentViewController controller = Get.put(
    BookAnAppointmentViewController(),
  );

  @override
  void initState() {
    super.initState();
    // Loading flips observables the shared controller exposes, so it has to
    // start after this frame rather than while the route is being built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getBookingInfo(widget.bookingId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          // "Review",
          S.current.review,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),

      // bottomNavigationBar: BottomPersistenceButton(
      //   onPressed: () {
      //
      //     final totalPrice = double.tryParse(
      //         controller.getBookingInfoModel.value.data?.priceTotal ?? "0") ??
      //         0.0;
      //
      //     final firstPayment = totalPrice * 0.5;
      //
      //     debugPrint("bookingId : ${widget.bookingId}");
      //     debugPrint("Total Price : $totalPrice");
      //     debugPrint("50% Payment : $firstPayment");
      //
      //     Get.to(
      //           () => AgreementDetailsView(
      //         bookingId: widget.bookingId ?? 0,
      //         hostId: widget.id ?? 0,
      //         totalPrice: firstPayment.toString(), // 🔥 sending 50% only
      //       ),
      //     );
      //   },
      //   label: S.current.pay_now.toUpperCase(),
      // ),
      bottomNavigationBar: BottomPersistenceButton(
        onPressed: () {
          final totalPrice = double.tryParse(controller.getBookingInfoModel.value.data?.hostAdvanceAmount ?? "0",) ?? 0.0;

        //  final firstPayment = totalPrice * 0.5;
        //   final firstPayment = totalPrice;
          final firstPayment = widget.totalHostAdvanceAmount;

          debugPrint("bookingId : ${widget.bookingId}");
          debugPrint("Total Price : $totalPrice");
          debugPrint("50% Payment : $firstPayment");
          Get.to(
                () => AgreementDetailsView(
              bookingId: widget.bookingId ?? 0,
              hostId: widget.id ?? 0,
              tipAmount: controller.tipController.text,
              totalPrice: firstPayment.toString(), // 🔥 50% + tip
            ),
          );
          // 🔥 Show tip dialog, then navigate with tip added
          // showTipDialog(
          //   baseAmount: firstPayment,
          //   onConfirm: (finalAmount) {
          //     Get.to(
          //       () => AgreementDetailsView(
          //         bookingId: widget.bookingId ?? 0,
          //         hostId: widget.id ?? 0,
          //         tipAmount: controller.tipController.text,
          //         totalPrice: finalAmount.toString(), // 🔥 50% + tip
          //       ),
          //     );
          //   },
          // );
        },
        label: S.current.pay_now.toUpperCase(),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await controller.getBookingInfo(widget.bookingId);
        },
        child: Obx(() {
          return controller.isBookingInfo.value
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(23),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: CommonListItemView(
                        name: widget.name ?? '',
                        address: widget.address ?? '',
                        distance: "${widget.distance ?? ''} ${S.current.km_away}",
                        rating: widget.rating ?? 0.0,
                        imageUrl: widget.imageUrl ?? '',
                      ),
                    ),
                    Gap(19),
                    Divider(
                      height: 24,
                      color: context.colorScheme.secondary,
                      thickness: 6,
                    ),
                    Gap(22),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 27.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText.medium(S.current.service_at, size: 14),
                          Gap(3),
                          CommonText.regular(
                            "${controller.getBookingInfoModel.value.data?.hostName ?? ""} ( \$${controller.getBookingInfoModel.value.data?.price} + ${controller.getBookingInfoModel.value.data?.taxPercentage}% = \$${controller.getBookingInfoModel.value.data?.priceTotal})",
                            size: 14,
                          ),
                          Gap(5),
                          // CommonText.medium(
                          //   S.current.payment_note,
                          //   size: 14,
                          //   color: context.colorScheme.error,
                          // ),


                          Gap(30),
                          CommonText.medium(S.current.host_advance_amount, size: 14),
                          Gap(3),
                          CommonText.regular(
                            "\$${controller.getBookingInfoModel.value.data?.hostAdvanceAmount??""}",
                            size: 14,
                          ),

                          ..._buildPetSections(),

                          Gap(30),
                          CommonText.medium(S.current.preferred_city, size: 14),
                          Gap(3),
                          CommonText.regular(
                            controller.getBookingInfoModel.value.data?.city ??
                                "",
                            size: 14,
                          ),
                          Gap(30),
                          CommonText.medium(
                            S.current.scheduled_date_time,
                            size: 14,
                          ),
                          Gap(3),
                          CommonText.regular(
                            controller
                                    .getBookingInfoModel
                                    .value
                                    .data
                                    ?.appointment ??
                                "",
                            size: 14,
                          ),

                          Gap(25),
                        ],
                      ),
                    ),
                  ],
                ),
              );
        }),
      ),
    );
  }

  // void showTipDialog({
  //   required double baseAmount,
  //   required Function(double finalAmount) onConfirm,
  // }) {
  //   Get.dialog(
  //     AlertDialog(
  //       title: const Text("Add a Tip"),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           const Text(
  //             "Tips are optional and go directly to your service provider.",
  //             style: TextStyle(fontSize: 13),
  //           ),
  //           const SizedBox(height: 15),
  //           CommonTextField(
  //             hintText: "Enter tip amount",
  //             labelText: "Tip Amount",
  //             eCommerce: true,
  //             controller: controller.tipController,
  //             keyboardType: TextInputType.numberWithOptions(decimal: true),
  //             validator: (value) {
  //               if (value != null && value.isNotEmpty) {
  //                 final tip = double.tryParse(value);
  //                 if (tip == null || tip < 0) {
  //                   return "Please enter a valid tip amount";
  //                 }
  //               }
  //               return null;
  //             },
  //           ),
  //         ],
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () {
  //             Get.back();
  //             onConfirm(baseAmount); // 👈 no tip, send base amount as-is
  //           },
  //           child: const Text("Skip"),
  //         ),
  //         ElevatedButton(
  //           onPressed: () {
  //             final tip = double.tryParse(controller.tipController.text) ?? 0.0;
  //             // controller.tipAmount.value = tip;
  //
  //             final finalAmount = baseAmount + tip; // 🔥 50% + tip
  //
  //             debugPrint("Base Amount : $baseAmount");
  //             debugPrint("Tip : $tip");
  //             debugPrint("Final Amount : $finalAmount");
  //
  //             Get.back();
  //             onConfirm(finalAmount); // 👈 send total with tip
  //           },
  //           child: const Text("Add"),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  /// Label + value pair in the style used throughout this screen.
  List<Widget> _infoField(String label, String value, {double gap = 30}) {
    if (value.trim().isEmpty) return [];
    return [
      Gap(gap),
      CommonText.medium(label, size: 14),
      Gap(3),
      CommonText.regular(value, size: 14),
    ];
  }

  /// One block per pet on the booking. A single-pet booking keeps the original
  /// layout (just the pet type); multi-pet bookings get a numbered section each,
  /// in the order the API returned them (`pet_index`).
  List<Widget> _buildPetSections() {
    final data = controller.getBookingInfoModel.value.data;
    final pets = controller.bookingInfoPets;

    if (pets.length <= 1) {
      final type =
          pets.isEmpty ? data?.type : (pets.first.type ?? data?.type);
      return _infoField(S.current.pet_type, type ?? "");
    }

    return [
      for (var i = 0; i < pets.length; i++) ...[
        Gap(30),
        CommonText.medium(S.current.pet_details_number(i + 1), size: 14),
        ..._infoField(S.current.pet_name, pets[i].petName ?? "", gap: 12),
        ..._infoField(S.current.pet_type, pets[i].type ?? "", gap: 12),
        ..._infoField(
          S.current.booking_id,
          pets[i].bookingId?.toString() ?? "",
          gap: 12,
        ),
        ..._infoField(
          S.current.slot_time,
          pets[i].slotTime ?? pets[i].appointment ?? "",
          gap: 12,
        ),
      ],
    ];
  }

  void showTipDialog({
    required double baseAmount,
    required Function(double finalAmount) onConfirm,
  }) {
    Get.dialog(
      AlertDialog(
        title: Text(S.current.add_tip_title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.current.tip_description,
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 15),
            CommonTextField(
              hintText: S.current.tip_amount_hint,
              labelText: S.current.tip_amount_label,
              eCommerce: true,
              controller: controller.tipController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  final tip = double.tryParse(value);
                  if (tip == null || tip < 0) {
                    return S.current.tip_invalid_error;
                  }
                }
                return null;
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              onConfirm(baseAmount); // 👈 no tip, send base amount as-is
            },
            child:  Text(S.current.skip),
          ),
          ElevatedButton(
            onPressed: () {
              final tip = double.tryParse(controller.tipController.text) ?? 0.0;
              // controller.tipAmount.value = tip;

              final finalAmount = baseAmount + tip; // 🔥 50% + tip

              debugPrint("Base Amount : $baseAmount");
              debugPrint("Tip : $tip");
              debugPrint("Final Amount : $finalAmount");

              Get.back();
              onConfirm(finalAmount); // 👈 send total with tip
            },
            child:  Text(S.current.add),
          ),
        ],
      ),
    );
  }
}
