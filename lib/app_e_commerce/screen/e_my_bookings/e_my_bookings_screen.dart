import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kissable_userapp/app_e_commerce/controller/my_order/my_orders_controller.dart';
import 'package:kissable_userapp/app_e_commerce/screen/details/details_screen.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/widgets/title_with_value_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class EMyBookingsScreen extends StatefulWidget {
  const EMyBookingsScreen({super.key});

  @override
  State<EMyBookingsScreen> createState() => _EMyBookingsScreenState();
}

class _EMyBookingsScreenState extends State<EMyBookingsScreen> {
  final MyOrdersController myOrdersController = Get.put(MyOrdersController());

  @override
  void initState() {
    myOrdersController.getMyOrders();
    super.initState();
  }

  String formatDate(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
    } catch (e) {
      return dateString; // fallback if parsing fails
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerView(),
      appBar: AppBar(
        title: CommonText.regular(
          S.current.my_orders,
          size: 16,
          color: context.colorScheme.secondary,
        ),
      ),
      body: Obx(() {
        return myOrdersController.isMyOrders.value
            ? Center(child: CircularProgressIndicator())
            : ListView.separated(
              itemCount: myOrdersController.getMyOrdersModel.value.data?.length??0,
              itemBuilder: (context, index) {
                var myOrderData =
                    myOrdersController.getMyOrdersModel.value.data?[index];
                return InkWell(
                  onTap: () {
                    Get.to(DetailsScreen(id: myOrderData?.id??0,));
                  },
                  child: Padding(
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
                                  TitleWithValueView(
                                    label: S.current.order_no,
                                    value: myOrderData?.orderId ?? "",
                                  ),
                                  Gap(3),
                                  TitleWithValueView(
                                    label: S.current.date_time,
                                    value: myOrderData?.placedOn != null
                                        ? formatDate("${myOrderData?.placedOn}")
                                        : "",
                                  ),
                                  Gap(3),
                                  TitleWithValueView(
                                    label: S.current.status,
                                    value: myOrderData?.status ?? "",
                                  ),
                                  Gap(3),
                                  // TitleWithValueView(
                                  //   label: S.current.products,
                                  //   value:
                                  //       "Lorem ipsum dolor sit amet, consectetur",
                                  // ),
                                  TitleWithValueView(
                                    label: S.current.products,
                                    value: myOrderData?.products != null
                                        ? myOrderData!.products!.map((e) => e.name).join(", ")
                                        : "",
                                  ),
                                  Gap(13),
                                  Row(
                                    children: [
                                      InkWell(
                                        // onTap: () {
                                        //
                                        //   debugPrint("hostId : ${bookingData[index].hostId}");
                                        //   bookingData[index].bookStatus == "pending"
                                        //       ? Get.to(() => BookAnAppointmentView(id: bookingData[index].hostId,bookingId: bookingData[index].bookingId,checkButton: true,))
                                        //       : Get.to(GiveRatingView(bookingId: "${bookingData[index].bookingId}",hostId: "${bookingData[index].hostId}",));
                                        // },
                                        onTap: () {
                                          Get.to(DetailsScreen(id: myOrderData?.id??0,));
                                        },
                                        child: Container(
                                          //  height: 30,
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 15,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(6),
                                            color:
                                            context.colorScheme.primary,
                                          ),
                                          child: Center(
                                            child: CommonText.medium(
                                              // index.isEven
                                              S.current.view_details,
                                              size: 12,
                                              color:
                                              context.colorScheme.surface,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  // Row(
                                  //   children: [
                                  //     Flexible(
                                  //       child: InkWell(
                                  //         onTap: () {
                                  //           // Get.to(
                                  //           //       () => BookingDetailsView(
                                  //           //     bookingId:
                                  //           //     bookingData[index].bookingId ?? 0,
                                  //           //   ),
                                  //           // );
                                  //         },
                                  //         child: Container(
                                  //           //  height: 30,
                                  //           padding: EdgeInsets.symmetric(
                                  //             horizontal: 15,
                                  //             vertical: 6,
                                  //           ),
                                  //           decoration: BoxDecoration(
                                  //             borderRadius:
                                  //                 BorderRadius.circular(6),
                                  //             border: Border.all(
                                  //               color:
                                  //                   context.colorScheme.primary,
                                  //               width: 1,
                                  //             ),
                                  //             color:
                                  //                 context.colorScheme.surface,
                                  //           ),
                                  //           child: CommonText.medium(
                                  //             S.current.cancel,
                                  //             size: 12,
                                  //             color:
                                  //                 context.colorScheme.primary,
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ),
                                  //     Gap(12),
                                  //     Expanded(
                                  //       child: InkWell(
                                  //         // onTap: () {
                                  //         //
                                  //         //   debugPrint("hostId : ${bookingData[index].hostId}");
                                  //         //   bookingData[index].bookStatus == "pending"
                                  //         //       ? Get.to(() => BookAnAppointmentView(id: bookingData[index].hostId,bookingId: bookingData[index].bookingId,checkButton: true,))
                                  //         //       : Get.to(GiveRatingView(bookingId: "${bookingData[index].bookingId}",hostId: "${bookingData[index].hostId}",));
                                  //         // },
                                  //         onTap: () {},
                                  //         child: Container(
                                  //           //  height: 30,
                                  //           padding: EdgeInsets.symmetric(
                                  //             horizontal: 15,
                                  //             vertical: 6,
                                  //           ),
                                  //           decoration: BoxDecoration(
                                  //             borderRadius:
                                  //                 BorderRadius.circular(6),
                                  //             color:
                                  //                 context.colorScheme.primary,
                                  //           ),
                                  //           child: Center(
                                  //             child: CommonText.medium(
                                  //               // index.isEven
                                  //               S.current.track_order,
                                  //               size: 12,
                                  //               color:
                                  //                   context.colorScheme.surface,
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
}
