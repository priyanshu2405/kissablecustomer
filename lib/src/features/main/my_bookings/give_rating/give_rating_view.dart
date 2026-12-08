import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/rating/rating_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/widgets/title_with_value_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class GiveRatingView extends StatefulWidget {
  final String bookingId;
  final String hostId;
  final String orderNo;
  final String dateTime;


  const GiveRatingView(
      {super.key, required this.bookingId, required this.hostId, required this.orderNo, required this.dateTime});

  @override
  State<GiveRatingView> createState() => _GiveRatingViewState();
}

class _GiveRatingViewState extends State<GiveRatingView> {
  final RatingController ratingController = Get.put(RatingController());
  @override
  void initState() {
    ratingController.getRating(widget.bookingId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.give_rating,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: Obx(() {
        return BottomPersistenceButton(
          isLoading: ratingController.isLoading.value,
          onPressed: () {
            ratingController.ratingAdd(widget.bookingId, widget.hostId);
          },
          label: S.current.submit.toUpperCase(),
        );
      }),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(24),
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
                    child: Image.asset(AppIcons.appLogo, fit: BoxFit.cover),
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
                      //       child: CommonText.medium(S.current.order_no,
                      //           size: 12),
                      //     ),
                      //     Expanded(child: CommonText.medium(":", size: 14)),
                      //     Expanded(
                      //       child: CommonText.medium(widget.orderNo, size: 12),
                      //     ),
                      //   ],
                      // ),
                      TitleWithValueView(
                        label: S.current.order_no,
                        value: widget.orderNo,
                      ),
                      Gap(3),
                      TitleWithValueView(
                        label: S.current.date_time,
                        value: widget.dateTime,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Gap(35),
            CommonText.medium(S.current.give_your_rating, size: 14),
            Gap(29),
            // RatingBar(
            //   initialRating: 4,
            //   minRating: 0,
            //   direction: Axis.horizontal,
            //   wrapAlignment: WrapAlignment.center,
            //   allowHalfRating: false,
            //   itemCount: 5,
            //   ratingWidget: RatingWidget(
            //     full: SvgImageFromAsset(
            //       AppIcons.fillStar,
            //       color: context.colorScheme.onErrorContainer,
            //     ),
            //     empty: SvgImageFromAsset(
            //       AppIcons.emptyStar,
            //       color: context.colorScheme.onErrorContainer,
            //     ),
            //     half: SizedBox.shrink(),
            //   ),
            //   itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
            //   onRatingUpdate: (rating) {
            //     debugPrint('Rating is: $rating');
            //   },
            // ),
            RatingBar(
              initialRating: ratingController.currentRating.value,
              minRating: 0,
              direction: Axis.horizontal,
              wrapAlignment: WrapAlignment.center,
              allowHalfRating: false,
              itemCount: 5,
              ratingWidget: RatingWidget(
                full: SvgImageFromAsset(
                  AppIcons.fillStar,
                  color: context.colorScheme.onErrorContainer,
                ),
                empty: SvgImageFromAsset(
                  AppIcons.emptyStar,
                  color: context.colorScheme.onErrorContainer,
                ),
                half: SizedBox.shrink(),
              ),
              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
              onRatingUpdate: (rating) {
                ratingController.currentRating.value =
                    rating; // Update the variable
                debugPrint('Rating is: $rating');
              },
            ),
            Gap(50),
            CommonText.medium(S.current.add_your_feedback, size: 14),
            Gap(18),
            CommonTextField(hintText: S.current.add_text_here, maxLines: 4),
          ],
        ),
      ),
    );
  }
}
