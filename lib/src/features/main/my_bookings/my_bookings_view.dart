import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/my_bookings/my_bookings_controller.dart';
import 'package:kissable_userapp/controller/rating/rating_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/features/main/home/appointment_book/book_an_appointment_view.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/booking_details/booking_details_view.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/give_rating/give_rating_view.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/widgets/title_with_value_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/stripe_payment_services.dart';

class MyBookingsView extends StatefulWidget {
  const MyBookingsView({super.key});

  @override
  State<MyBookingsView> createState() => _MyBookingsViewState();
}

class _MyBookingsViewState extends State<MyBookingsView> {
  final MyBookingsController myBookingsController = Get.put(
    MyBookingsController(),
  );
  final RatingController ratingController = Get.put(RatingController());
  StripePaymentService get stripePaymentService =>
      Get.put(StripePaymentService());

  @override
  void initState() {
    myBookingsController.getMyBooking();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*drawer: DrawerView(),
      appBar: AppBar(
        //backIcon: false,
        title: CommonText.regular(
          S.current.my_bookings,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),*/
      body: Obx(() {
        if (myBookingsController.isMyBooking.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final bookingData = myBookingsController.getMyBookingModel.value.data;

        if (bookingData == null || bookingData.isEmpty) {
          return Center(
            child: Text(
              S.current.no_bookings_available,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          );
        }

        return ListView.separated(
          itemCount:
              myBookingsController.getMyBookingModel.value.data?.length ?? 0,
          itemBuilder: (context, index) {
            if (bookingData[index].rating == 1) {
              ratingController.getRating("${bookingData[index].bookingId}");
            }
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 21.0,
                vertical: 21.0,
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 67,
                        width: 67,
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          gradient: LinearGradient(
                            colors: [
                              context.colorScheme.onSecondaryFixed,
                              context.colorScheme.onSecondaryFixedVariant,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset(
                            AppIcons.appLogo,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Gap(22),
                      Expanded(
                        child: Column(
                          children: [
                            // Row(
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Expanded(
                            //       child: CommonText.medium(
                            //         S.current.order_no,
                            //         size: 12,
                            //       ),
                            //     ),
                            //     CommonText.medium(":", size: 14),
                            //     Gap(4),
                            //     Expanded(
                            //       child: CommonText.medium(
                            //         bookingData[index].orderNo ?? "",
                            //         size: 12,
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            TitleWithValueView(
                              label: S.current.order_no,
                              value: bookingData[index].orderNo ?? "",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.order_total,
                              value: "\$${bookingData[index].orderTotal ?? "0"}",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.paid_amount,
                              value: "\$${bookingData[index].paidAmount ?? "0"}",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.remaining_amount,
                              value:
                                  "\$${bookingData[index].remainingAmount ?? "0"}",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.pet_count,
                              value: "${bookingData[index].petCount ?? 0}",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.pet_names,
                              value: bookingData[index].petNames ?? "",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.completed_pets,
                              value:
                                  "${bookingData[index].petsCompleted ?? 0} / ${bookingData[index].petCount ?? 0}",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.remaining_pets,
                              value: "${bookingData[index].petsRemaining ?? 0}",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.date_time,
                              value:
                                  "${bookingData[index].appointmentDate ?? ""},\n${bookingData[index].appointmentTimeRange}",
                            ),
                            Gap(3),
                            TitleWithValueView(
                              label: S.current.status,
                              value: bookingData[index].bookStatus ?? "",
                            ),
                            Gap(13),
                            // Row(
                            //   children: [
                            //     Flexible(
                            //       child: InkWell(
                            //         onTap: () {
                            //           // Navigator.push(
                            //           //   context,
                            //           //   MaterialPageRoute(
                            //           //     builder: (_) => BookingDetailsView(),
                            //           //   ),
                            //           // );
                            //           Get.to(
                            //             () => BookingDetailsView(
                            //               bookingId:
                            //                   bookingData[index].bookingId ?? 0,
                            //             ),
                            //           );
                            //         },
                            //         child: Container(
                            //           //  height: 30,
                            //           padding: EdgeInsets.symmetric(
                            //             horizontal: 15,
                            //             vertical: 6,
                            //           ),
                            //           decoration: BoxDecoration(
                            //             borderRadius: BorderRadius.circular(6),
                            //             border: Border.all(
                            //               color: context.colorScheme.primary,
                            //               width: 1,
                            //             ),
                            //             color: context.colorScheme.surface,
                            //           ),
                            //           child: CommonText.medium(
                            //             S.current.view_details,
                            //             size: 12,
                            //             color: context.colorScheme.primary,
                            //           ),
                            //         ),
                            //       ),
                            //     ),
                            //     Gap(12),
                            //     (bookingData[index].bookStatus == "Assigned" ||
                            //             bookingData[index].bookStatus ==
                            //                 "Work Started")
                            //         ? SizedBox()
                            //         : Expanded(
                            //           child: InkWell(
                            //             // onTap: () {
                            //             //
                            //             //   debugPrint("hostId : ${bookingData[index].hostId}");
                            //             //   bookingData[index].bookStatus == "pending"
                            //             //       ? Get.to(() => BookAnAppointmentView(id: bookingData[index].hostId,bookingId: bookingData[index].bookingId,checkButton: true,))
                            //             //       : Get.to(GiveRatingView(bookingId: "${bookingData[index].bookingId}",hostId: "${bookingData[index].hostId}",));
                            //             // },
                            //             onTap: () {
                            //               debugPrint(
                            //                 "hostId : ${bookingData[index].hostId}",
                            //               );
                            //
                            //               if (bookingData[index].bookStatus ==
                            //                   "Pending") {
                            //                 Get.to(
                            //                   () => BookAnAppointmentView(
                            //                     id: bookingData[index].hostId,
                            //                     bookingId:
                            //                         bookingData[index]
                            //                             .bookingId,
                            //                     checkButton: true,
                            //                   ),
                            //                 );
                            //               } else {
                            //                 // Check rating value
                            //                 if (bookingData[index].rating ==
                            //                     0) {
                            //                   // Open the rating screen
                            //                   Get.to(
                            //                     () => GiveRatingView(
                            //                       bookingId:
                            //                           "${bookingData[index].bookingId}",
                            //                       hostId:
                            //                           "${bookingData[index].hostId}",
                            //                       orderNo:
                            //                           bookingData[index]
                            //                               .orderNo ??
                            //                           "",
                            //                       dateTime:
                            //                           "${bookingData[index].appointmentDate ?? ""},\n${bookingData[index].appointmentTime ?? ""}",
                            //                     ),
                            //                   );
                            //                 } else if (bookingData[index]
                            //                         .rating ==
                            //                     1) {
                            //                   // Show dialog with rating data
                            //                   _showRatingDialog(
                            //                     "${bookingData[index].bookingId}",
                            //                   );
                            //                 }
                            //               }
                            //             },
                            //             child: Container(
                            //               //  height: 30,
                            //               padding: EdgeInsets.symmetric(
                            //                 horizontal: 15,
                            //                 vertical: 6,
                            //               ),
                            //               decoration: BoxDecoration(
                            //                 borderRadius: BorderRadius.circular(
                            //                   6,
                            //                 ),
                            //                 color: context.colorScheme.primary,
                            //               ),
                            //               child: Center(
                            //                 child: CommonText.medium(
                            //                   // index.isEven
                            //                   bookingData[index].bookStatus ==
                            //                           "Pending"
                            //                       ? S.current.edit.toUpperCase()
                            //                       : S.current.give_rating,
                            //                   size: 12,
                            //                   color:
                            //                       context.colorScheme.surface,
                            //                 ),
                            //               ),
                            //             ),
                            //           ),
                            //         ),
                            //   ],
                            // ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                children: [
                                  /// ---------------- VIEW DETAILS ----------------
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        Get.to(
                                          () => BookingDetailsView(
                                            bookingId:
                                                bookingData[index].bookingId ?? 0,
                                          ),
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(
                                            color: context.colorScheme.primary,
                                            width: 1,
                                          ),
                                          color: context.colorScheme.surface,
                                        ),
                                        // child: CommonText.medium(
                                        //   S.current.view_details,
                                        //   size: 12,
                                        //   color: context.colorScheme.primary,
                                        // ),
                                        child: Icon(
                                          Icons.remove_red_eye_outlined,
                                          color: context.colorScheme.primary,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  ),

                                  /// ---------------- PAY NOW BUTTON ----------------
                                  if (bookingData[index].isPayment == 0) ...[
                                    const Gap(12),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          final baseAmount = bookingData[index]
                                              .remainingAmountValue;

                                          showTipDialog(
                                            baseAmount: baseAmount,
                                            onConfirm: (finalAmount) {
                                              debugPrint("finalAmount : $finalAmount");
                                              debugPrint("tipAmount : ${myBookingsController.tipController.text}");
                                              debugPrint("baseAmount : $baseAmount");
                                              // Get.back();
                                              stripePaymentService.buyNow(
                                                context,
                                                finalAmount.toString(),
                                                bookingId: bookingData[index].bookingId,
                                                hostId: bookingData[index].hostId,
                                                tipAmount: myBookingsController.tipController.text,
                                              );
                                            },
                                          );
                                          // Navigate to payment screen
                                          // stripePaymentService.buyNow(
                                          //   context,
                                          //   bookingData[index].remainingAmount.toString() ?? '',
                                          //   bookingId: bookingData[index].bookingId,
                                          //   hostId: bookingData[index].hostId,
                                          //   // tipAmount: tipAmount
                                          // );
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            color: context.colorScheme.primary,
                                          ),
                                          child: Center(
                                            child: CommonText.medium(
                                             S.current.pay_now,
                                              size: 11,
                                              color:
                                              context.colorScheme.surface,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],

                                  /// ---------------- EDIT (only while Pending) ----------------
                                  if (bookingData[index].isPending) ...[
                                    const Gap(12),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          debugPrint(
                                            "hostId : ${bookingData[index].hostId}",
                                          );
                                          Get.to(
                                            () => BookAnAppointmentView(
                                              id: bookingData[index].hostId,
                                              bookingId:
                                                  bookingData[index].bookingId,
                                              checkButton: true,
                                            ),
                                          );
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            color: context.colorScheme.primary,
                                          ),
                                          child: const Icon(
                                            Icons.edit,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],

                                  /// ------- GIVE RATING (only once the whole order is completed) -------
                                  if (bookingData[index].isCompleted) ...[
                                    const Gap(12),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          if (bookingData[index].rating == 1) {
                                            _showRatingDialog(
                                              "${bookingData[index].bookingId}",
                                            );
                                          } else {
                                            Get.to(
                                              () => GiveRatingView(
                                                bookingId:
                                                    "${bookingData[index].bookingId}",
                                                hostId:
                                                    "${bookingData[index].hostId}",
                                                orderNo:
                                                    bookingData[index].orderNo ??
                                                    "",
                                                dateTime:
                                                    "${bookingData[index].appointmentDate ?? ""},\n${bookingData[index].appointmentTimeRange}",
                                              ),
                                            );
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            color: context.colorScheme.primary,
                                          ),
                                          child: const Icon(
                                            Icons.star_rate,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // Positioned(
                  //   right: 00,
                  //   child: bookingData[index].bookStatus == "pending"?Container(
                  //     height: 25,width: 25,
                  //     decoration: BoxDecoration(
                  //       shape: BoxShape.circle,
                  //       border: Border.all(color: context.colorScheme.primary,width: 2)
                  //     ),
                  //     child: Center(
                  //       child: Icon(
                  //         Icons.edit,
                  //         color: context.colorScheme.onSurface,
                  //         size: 14,
                  //       ),
                  //     ),
                  //   ):SizedBox(),
                  // ),
                ],
              ),
            );
          },
          separatorBuilder: (context, _) {
            return Divider(
              height: 24,
              color: context.colorScheme.secondary,
              thickness: 6,
            );
          },
        );
      }),
    );
  }

  void _showRatingDialog(String bookingId) async {
    // Get rating data first
    await ratingController.getRating(bookingId);

    if (ratingController.getRatingModel.value.data != null) {
      Get.dialog(
        AlertDialog(
          title: Text('Rating Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rating : ${ratingController.getRatingModel.value.data!.rating ?? 'N/A'} ⭐',
              ),
              SizedBox(height: 8),
              Text(
                'Comment : ${ratingController.getRatingModel.value.data!.comment ?? 'No comment'}',
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: Text('Close')),
          ],
        ),
      );
    } else {
      // Handle case where rating data couldn't be fetched
      Get.snackbar(
        'Error',
        'Could not fetch rating details',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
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
              controller: myBookingsController.tipController,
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
              final tip = double.tryParse(myBookingsController.tipController.text) ?? 0.0;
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
