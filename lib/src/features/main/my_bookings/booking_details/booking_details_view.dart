import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kissable_userapp/controller/my_bookings/my_bookings_controller.dart';
import 'package:kissable_userapp/controller/rating/rating_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/main/home/appointment_book/book_an_appointment_view.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/give_rating/give_rating_view.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/widgets/pet_details_card.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/widgets/title_with_value_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:permission_handler/permission_handler.dart';

class BookingDetailsView extends StatefulWidget {
  final int? bookingId;

  const BookingDetailsView({super.key, this.bookingId});

  @override
  State<BookingDetailsView> createState() => _BookingDetailsViewState();
}

class _BookingDetailsViewState extends State<BookingDetailsView> {
  final Completer<GoogleMapController> _mapController = Completer();
  final Set<Marker> _markers = {};
  LatLng? _currentLatLng;
  final MyBookingsController myBookingsController = Get.put(
    MyBookingsController(),
  );
  final RatingController ratingController = Get.put(RatingController());
  @override
  void initState() {
    _getCurrentLocation();
    myBookingsController.getBookingDetails(widget.bookingId ?? 0);
    super.initState();
  }

  // Future<void> _getCurrentLocation() async {
  //   LocationPermission permission = await Geolocator.requestPermission();
  //
  //   if (permission == LocationPermission.denied) {
  //     permission = await Geolocator.requestPermission();
  //   }
  //
  //   if (permission == LocationPermission.deniedForever) {
  //     await openAppSettings().then((value) async {
  //       Position position = await Geolocator.getCurrentPosition(
  //         locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
  //       );
  //       return position;
  //     });
  //     return;
  //   }
  //
  //   Position position = await Geolocator.getCurrentPosition(
  //     locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
  //   );
  //
  //   setState(() {
  //     _currentLatLng = LatLng(position.latitude, position.longitude);
  //     _markers.add(
  //       Marker(
  //         markerId: MarkerId("current_location"),
  //         position: _currentLatLng ?? LatLng(20.5937, 78.9629),
  //         infoWindow: InfoWindow(title: "You are here"),
  //       ),
  //     );
  //   });
  //
  //   // Move camera to current location
  //   final GoogleMapController controller = await _mapController.future;
  //   controller.animateCamera(
  //     CameraUpdate.newCameraPosition(
  //       CameraPosition(target: _currentLatLng!, zoom: 12),
  //     ),
  //   );
  // }

  Future<void> _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      await openAppSettings().then((value) async {
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
        );
        return position;
      });
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
    );

    if (!mounted) return;

    setState(() {
      _currentLatLng = LatLng(position.latitude, position.longitude);

      // Clear existing markers
      _markers.clear();

      // Add current location marker
      _markers.add(
        Marker(
          markerId: MarkerId("current_location"),
          position: _currentLatLng ?? LatLng(20.5937, 78.9629),
          infoWindow: InfoWindow(title: "You are here"),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );

      // Add booking location marker if available
      // final bookingLat = myBookingsController.getBookingDetailsModel.value.data?.latitude;
      // final bookingLng = myBookingsController.getBookingDetailsModel.value.data?.longitude;
      final bookingLatStr =
          myBookingsController.getBookingDetailsModel.value.data?.latitude;
      final bookingLngStr =
          myBookingsController.getBookingDetailsModel.value.data?.longitude;

      final double? bookingLat =
          bookingLatStr != null ? double.tryParse(bookingLatStr) : null;
      final double? bookingLng =
          bookingLngStr != null ? double.tryParse(bookingLngStr) : null;

      if (bookingLat != null && bookingLng != null) {
        _markers.add(
          Marker(
            markerId: MarkerId("booking_location"),
            position: LatLng(bookingLat, bookingLng),
            infoWindow: InfoWindow(title: "Booking Location"),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRed,
            ),
          ),
        );
      }
    });

    // Move camera to show both markers or current location
    final GoogleMapController controller = await _mapController.future;

    if (!mounted) return;

    // final bookingLat = myBookingsController.getBookingDetailsModel.value.data?.latitude;
    // final bookingLng = myBookingsController.getBookingDetailsModel.value.data?.longitude;

    final bookingLatStr =
        myBookingsController.getBookingDetailsModel.value.data?.latitude;
    final bookingLngStr =
        myBookingsController.getBookingDetailsModel.value.data?.longitude;

    final double? bookingLat =
        bookingLatStr != null ? double.tryParse(bookingLatStr) : null;
    final double? bookingLng =
        bookingLngStr != null ? double.tryParse(bookingLngStr) : null;

    if (bookingLat != null && bookingLng != null && _currentLatLng != null) {
      // Show both markers by fitting bounds
      LatLngBounds bounds = _calculateBounds([
        _currentLatLng!,
        LatLng(bookingLat, bookingLng), // ✅ Now both are double
      ]);

      controller.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 100.0), // 100.0 is padding
      );
    } else if (bookingLat != null && bookingLng != null) {
      // Show only booking location
      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: LatLng(bookingLat, bookingLng), zoom: 12),
        ),
      );
    } else {
      // Show only current location
      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: _currentLatLng!, zoom: 12),
        ),
      );
    }
  }

  // Helper method to calculate bounds for multiple markers
  LatLngBounds _calculateBounds(List<LatLng> positions) {
    double minLat = positions.first.latitude;
    double maxLat = positions.first.latitude;
    double minLng = positions.first.longitude;
    double maxLng = positions.first.longitude;

    for (LatLng position in positions) {
      minLat = math.min(minLat, position.latitude);
      maxLat = math.max(maxLat, position.latitude);
      minLng = math.min(minLng, position.longitude);
      maxLng = math.max(maxLng, position.longitude);
    }

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.details,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar:
        (  myBookingsController.getBookingDetailsModel.value.data?.status == "Assigned" || myBookingsController.getBookingDetailsModel.value.data?.status == "Work Started")
              ? SizedBox()
              : BottomPersistenceButton(
                // onPressed: () {
                //   myBookingsController.getBookingDetailsModel.value.data?.status ==
                //           "pending"
                //       ? Get.to(
                //         () => BookAnAppointmentView(
                //           id:
                //               myBookingsController
                //                   .getBookingDetailsModel
                //                   .value
                //                   .data
                //                   ?.hostId,
                //           bookingId:
                //               myBookingsController
                //                   .getBookingDetailsModel
                //                   .value
                //                   .data
                //                   ?.bookingId,
                //           checkButton: true,
                //         ),
                //       )
                //       : Get.to(
                //         GiveRatingView(
                //           bookingId:
                //               "${myBookingsController.getBookingDetailsModel.value.data?.bookingId}",
                //           hostId:
                //               "${myBookingsController.getBookingDetailsModel.value.data?.hostId}",
                //         ),
                //       );
                //   // Navigator.push(context, MaterialPageRoute(builder: (_) => GiveRatingView()));
                // },
                onPressed: () {
                  final bookingData =
                      myBookingsController.getBookingDetailsModel.value.data;

                  if (bookingData?.status == "Pending") {
                    Get.to(
                      () => BookAnAppointmentView(
                        id: bookingData?.hostId,
                        bookingId: bookingData?.bookingId,
                        checkButton: true,
                      ),
                    );
                  } else {
                    // Check rating value
                    if (bookingData?.rating == 0) {
                      // Open the rating screen
                      Get.to(
                        () => GiveRatingView(
                          bookingId: "${bookingData?.bookingId}",
                          hostId: "${bookingData?.hostId}",
                          orderNo: bookingData?.orderNo ?? "",
                          dateTime: bookingData?.appointment ?? "",
                        ),
                      );
                    } else if (bookingData?.rating == 1) {
                      // Show dialog with rating data
                      _showRatingDialog("${bookingData?.bookingId}");
                    }
                  }
                },
                label:
                    myBookingsController
                                .getBookingDetailsModel
                                .value
                                .data
                                ?.status ==
                            "Pending"
                        ? S.current.edit.toUpperCase()
                        : S.current.give_rating.toUpperCase(),
              ),
      body: Obx(() {
        return myBookingsController.isBookingDetails.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(24),
                        // Row(
                        //   crossAxisAlignment: CrossAxisAlignment.start,
                        //   children: [
                        //     Expanded(child: CommonText.medium(S.current.order_no, size: 12)),
                        //     Expanded(child: CommonText.medium(":", size: 14)),
                        //     Expanded(child: CommonText.medium("#452788", size: 12)),
                        //   ],
                        // ),
                        TitleWithValueView(
                          label: S.current.order_no,
                          value:
                              myBookingsController
                                  .getBookingDetailsModel
                                  .value
                                  .data
                                  ?.orderNo ??
                              "",
                        ),
                        Gap(18),
                        TitleWithValueView(
                          label: S.current.service_at,
                          value:
                              myBookingsController
                                  .getBookingDetailsModel
                                  .value
                                  .data
                                  ?.serviceAt ??
                              "",
                        ),
                        Gap(12),
                        TitleWithValueView(
                          label: S.current.preferred_city,
                          value:
                              myBookingsController
                                  .getBookingDetailsModel
                                  .value
                                  .data
                                  ?.city ??
                              "",
                        ),
                        Gap(12),
                        TitleWithValueView(
                          label: "Paid Amount",
                          value:
                              "\$${myBookingsController.getBookingDetailsModel.value.data?.price} Paid",
                        ),
                        Gap(12),
                        TitleWithValueView(
                          label: S.current.date_time,
                          value:
                              "${myBookingsController.getBookingDetailsModel.value.data?.appointment}",
                        ),
                        Gap(12),
                        TitleWithValueView(
                          label: S.current.status,
                          value:
                              myBookingsController
                                  .getBookingDetailsModel
                                  .value
                                  .data
                                  ?.status ??
                              "",
                        ),
                        Gap(18),
                        CommonText.medium(
                          S.current.your_address,
                          size: 14,
                          color: context.colorScheme.inversePrimary,
                        ),
                        Gap(8),
                        CommonText.medium(
                          myBookingsController
                                  .getBookingDetailsModel
                                  .value
                                  .data
                                  ?.address ??
                              "",
                          size: 12,
                          color: context.colorScheme.inversePrimary,
                        ),
                        Gap(24),

                        Container(
                          height: 120,
                          width: double.infinity,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: context.colorScheme.inverseSurface,
                              width: 0.5,
                            ),
                          ),
                          child: GoogleMap(
                            mapType: MapType.normal,
                            myLocationEnabled: true,
                            zoomControlsEnabled: false,
                            myLocationButtonEnabled: false,
                            initialCameraPosition: CameraPosition(
                              target: LatLng(
                                // Use booking location if available, otherwise use current location or default
                                _currentLatLng?.latitude ?? 20.5937,
                                _currentLatLng?.longitude ?? 78.9629,
                              ),
                              zoom: 5,
                            ),
                            markers: _markers,
                            onMapCreated: (GoogleMapController controller) {
                              _mapController.complete(controller);
                            },
                          ),
                        ),
                        Gap(22),
                      ],
                    ),
                  ),
                  Builder(
                    builder: (_) {
                      final pets =
                          myBookingsController
                              .getBookingDetailsModel
                              .value
                              .data
                              ?.pets ??
                          [];

                      // Single-pet / legacy bookings have no `pets` array, so
                      // fall back to the booking level images.
                      if (pets.isEmpty) {
                        final images =
                            myBookingsController
                                .getBookingDetailsModel
                                .value
                                .data
                                ?.images ??
                            [];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 24.0),
                              child: CommonText.medium(
                                S.current.uploaded_images,
                                size: 14,
                                color: context.colorScheme.inversePrimary,
                              ),
                            ),
                            const Gap(14),
                            BookingImagesSection(
                              title: S.current.before,
                              emptyLabel: S.current.no_before_images_available,
                              images:
                                  images.where((x) => x.type == 0).toList(),
                              horizontalPadding: 24.0,
                            ),
                            const Gap(14),
                            BookingImagesSection(
                              title: S.current.after,
                              emptyLabel: S.current.no_after_images_available,
                              images:
                                  images.where((x) => x.type == 1).toList(),
                              horizontalPadding: 24.0,
                            ),
                            const Gap(30),
                          ],
                        );
                      }

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText.medium(
                              "${S.current.pets_label} (${pets.length})",
                              size: 14,
                              color: context.colorScheme.inversePrimary,
                            ),
                            const Gap(14),
                            ...pets.asMap().entries.map(
                              (entry) => PetDetailsCard(
                                pet: entry.value,
                                index: entry.key,
                              ),
                            ),
                            const Gap(14),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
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
}
