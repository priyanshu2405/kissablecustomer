// import 'dart:async';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:kissable_userapp/controller/home/home_controller.dart';
// import 'package:kissable_userapp/core/src/extension/context_extension.dart';
// import 'package:kissable_userapp/packages/components/common_list_item_view.dart';
// import 'package:kissable_userapp/packages/components/common_text_field.dart';
// import 'package:kissable_userapp/packages/components/drawer_view.dart';
// import 'package:kissable_userapp/packages/components/image.dart';
// import 'package:kissable_userapp/packages/components/text.dart';
// import 'package:kissable_userapp/packages/resources/src/icons.dart';
// import 'package:kissable_userapp/src/features/auth/select_location/controller.dart';
// import 'package:kissable_userapp/src/features/auth/select_location/location_screen.dart';
// import 'package:kissable_userapp/src/features/auth/select_location/select_location_view.dart';
// import 'package:kissable_userapp/src/features/main/home/agreement_waiver/agreement_details_view.dart';
// import 'package:kissable_userapp/src/features/main/home/agreement_waiver/agreement_review_view.dart';
// import 'package:kissable_userapp/src/features/main/home/agreement_waiver/agreement_waiver_view.dart';
// import 'package:kissable_userapp/src/features/main/home/appointment_book/book_an_appointment_view.dart';
// import 'package:kissable_userapp/src/features/main/home/payment_success/payment_success_view.dart';
// import 'package:kissable_userapp/src/features/notification/notification_view.dart';
// import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
//
// class HomeView extends StatefulWidget {
//   const HomeView({super.key});
//
//   @override
//   State<HomeView> createState() => _HomeViewState();
// }
//
// class _HomeViewState extends State<HomeView> {
//   bool isMapView = false;
//   final Completer<GoogleMapController> _mapController = Completer();
//   final CreateNewInspectionController controller = Get.put(
//     CreateNewInspectionController(),
//   );
//
//   final Set<Marker> _markers = {};
//   final LatLng baseLocation = const LatLng(20.5937, 78.9629);
//   bool isMarkerTap = false;
//   final HomeController homeController = Get.put(HomeController());
//
//   @override
//   void initState() {
//     super.initState();
//     _addNearbyMarkers();
//     _initializeMap();
//   }
//
//   LatLng? selectedLocation;
//   String selectedAddress = "";
//
//   void _addNearbyMarkers() {
//     // Simulate nearby locations by offsetting lat/lng
//     List<LatLng> nearbyLocations = [
//       LatLng(baseLocation.latitude + 0.01, baseLocation.longitude + 0.01),
//       LatLng(baseLocation.latitude - 0.01, baseLocation.longitude + 0.01),
//       LatLng(baseLocation.latitude + 0.01, baseLocation.longitude - 0.01),
//       LatLng(baseLocation.latitude - 0.01, baseLocation.longitude - 0.01),
//       LatLng(baseLocation.latitude + 0.015, baseLocation.longitude - 0.005),
//     ];
//
//     setState(() {
//       // Add main marker
//       _markers.add(
//         Marker(
//           markerId: const MarkerId("base"),
//           position: baseLocation,
//           infoWindow: const InfoWindow(title: "Center Point"),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//           onTap: () {
//             //print("isMarkerTap:: $isMarkerTap");
//             setState(() {
//               isMarkerTap = true;
//             });
//           },
//         ),
//       );
//
//       // Add nearby markers
//       for (int i = 0; i < nearbyLocations.length; i++) {
//         _markers.add(
//           Marker(
//             markerId: MarkerId("nearby_$i"),
//             position: nearbyLocations[i],
//             infoWindow: InfoWindow(title: "Nearby Place ${i + 1}"),
//             icon: BitmapDescriptor.defaultMarkerWithHue(
//               BitmapDescriptor.hueRed,
//             ),
//             onTap: () {
//               // print("isMarkerTap:: $isMarkerTap");
//               setState(() {
//                 isMarkerTap = true;
//               });
//             },
//           ),
//         );
//       }
//     });
//   }
//
//   // void _addNearbyMarkers() {
//   //   setState(() {
//   //     // Clear existing markers first
//   //     _markers.clear();
//   //
//   //     // Add main/base marker (current location)
//   //     _markers.add(
//   //       Marker(
//   //         markerId: const MarkerId("base"),
//   //         position: baseLocation,
//   //         infoWindow: const InfoWindow(title: "Your Location"),
//   //         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
//   //         onTap: () {
//   //           setState(() {
//   //             isMarkerTap = true;
//   //           });
//   //         },
//   //       ),
//   //     );
//   //
//   //     // Add markers from API data instead of hardcoded locations
//   //     if (homeController.getUserHomeDataModel.value.data != null) {
//   //       for (int i = 0; i < homeController.getUserHomeDataModel.value.data!.length; i++) {
//   //         var userData = homeController.getUserHomeDataModel.value.data![i];
//   //
//   //         // Parse latitude and longitude from API data
//   //         double? lat = double.tryParse(userData.latitude?.toString() ?? '');
//   //         double? lng = double.tryParse(userData.longitude?.toString() ?? '');
//   //
//   //         if (lat != null && lng != null) {
//   //           _markers.add(
//   //             Marker(
//   //               markerId: MarkerId("api_location_${userData.id ?? i}"),
//   //               position: LatLng(lat, lng),
//   //               infoWindow: InfoWindow(
//   //                 title: userData.name ?? "Location ${i + 1}",
//   //                 snippet: userData.address ?? "Tap for more details",
//   //               ),
//   //               icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//   //               onTap: () {
//   //                 setState(() {
//   //                   isMarkerTap = true;
//   //                 });
//   //                 // Optional: Handle marker tap to show details or navigate
//   //                 _onApiMarkerTap(userData, i);
//   //               },
//   //             ),
//   //           );
//   //         }
//   //       }
//   //     }
//   //   });
//   // }
//   void _onApiMarkerTap(dynamic userData, int index) {
//     print("Tapped marker for: ${userData?.name ?? 'Location $index'}");
//
//     // You can navigate to booking page directly from map
//     // Get.to(BookAnAppointmentView(
//     //   id: userData?.id ?? 0,
//     //   name: userData?.name ?? '',
//     //   address: userData?.address ?? '',
//     //   distance: userData?.distance ?? '',
//     //   rating: userData?.rating ?? 0.0,
//     //   imageUrl: userData?.profileImage ?? '',
//     // ));
//   }
//
//   void _updateMarker(LatLng position) {
//     setState(() {
//       // Update selected location data
//       selectedLocation = position;
//       selectedAddress = homeController.addressController.text;
//
//       controller.markers.clear();
//       controller.markers.add(
//         Marker(
//           markerId: MarkerId('selected_location'),
//           position: position,
//           infoWindow: InfoWindow(title: homeController.addressController.text),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         ),
//       );
//     });
//
//     controller.updateSelectedLocation(
//       position,
//       homeController.addressController.text,
//     );
//
//     // Print location data whenever marker is updated
//     print("Selected Location Data:");
//     print("Address: $selectedAddress");
//     print("Latitude: ${position.latitude}");
//     print("Longitude: ${position.longitude}");
//
//     homeController.getUserHomeData(
//       position.latitude.toString(),
//       position.longitude.toString(),
//     ).then((_) {
//       // After API call completes, refresh the markers
//       _addNearbyMarkers();
//     });
//   }
//
//   Future<void> _initializeMap() async {
//     try {
//       await _checkAndRequestPermissions();
//       await _goToCurrentLocation(); // Call current location method
//     } catch (e) {
//       print("Error initializing map: $e");
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text(S.current.failedToInitializeMap)));
//     }
//   }
//
//   Future<void> _checkAndRequestPermissions() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(S.current.pleaseEnableLocationServices)),
//       );
//       return;
//     }
//
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(S.current.locationPermissionDenied)),
//         );
//         return;
//       }
//     }
//
//     if (permission == LocationPermission.deniedForever) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(S.current.labelLocation),
//           action: SnackBarAction(
//             label: 'Open Settings',
//             onPressed: () => Geolocator.openAppSettings(),
//           ),
//         ),
//       );
//       return;
//     }
//   }
//
//   Future<void> _goToCurrentLocation() async {
//     await controller.getCurrentLocation();
//     if (controller.currentLatLng.value != null) {
//       // Update selected location with current location
//       selectedLocation = controller.currentLatLng.value!;
//       selectedAddress = controller.property_address.text;
//       homeController.addressController.text = selectedAddress;
//
//       _updateMarker(controller.currentLatLng.value!);
//
//       // Print current location data
//       print("Current Location Data:");
//       print("Address: $selectedAddress");
//       print("Latitude: ${controller.currentLatLng.value!.latitude}");
//       print("Longitude: ${controller.currentLatLng.value!.longitude}");
//
//       if (_mapController.isCompleted) {
//         final mapController = await _mapController.future;
//         mapController.animateCamera(
//           CameraUpdate.newCameraPosition(
//             CameraPosition(target: controller.currentLatLng.value!, zoom: 14),
//           ),
//         );
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawerDragStartBehavior: DragStartBehavior.down,
//       drawerEdgeDragWidth: Get.width,
//       endDrawerEnableOpenDragGesture: true,
//
//       resizeToAvoidBottomInset: false,
//       //  endDrawer: DrawerView(),
//       //  drawer: DrawerView(),
//       //   appBar: AppBar(
//       //     automaticallyImplyLeading: false,
//       //     title: CommonText.regular(
//       //       "Home",
//       //       color: context.colorScheme.surface,
//       //       size: 16,
//       //     ),
//       //   /*  leading: IconButton(
//       //       onPressed: () {
//       //         Scaffold.of(context).openEndDrawer();
//       //       },
//       //       icon: Icon(Icons.menu),
//       //     ),*/
//       //     actions: [
//       //       InkWell(
//       //         onTap: () {
//       //           Navigator.push(
//       //             context,
//       //             MaterialPageRoute(builder: (_) => NotificationView()),
//       //           );
//       //         },
//       //         child: SvgImageFromAsset(AppIcons.notification),
//       //       ),
//       //       Gap(16),
//       //     ],
//       //   ),
//       bottomNavigationBar:
//           isMapView == true /*|| isMarkerTap == true*/
//               ? null /*BottomAppBar(
//               padding: EdgeInsets.zero,
//               child: Container(
//                 height: 200,
//                 padding: EdgeInsets.symmetric(horizontal: 21),
//                 clipBehavior: Clip.hardEdge,
//                 decoration: BoxDecoration(
//                   color: context.colorScheme.onSecondary,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(10),
//                     topRight: Radius.circular(10),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Color.fromRGBO(0, 0, 0, 0.11),
//                       offset: Offset(0, -2),
//                       blurRadius: 4,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//                 child: Expanded(
//                   child: SingleChildScrollView(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Align(
//                           alignment: Alignment.topRight,
//                           child: IconButton(
//                             onPressed: () {},
//                             icon: Icon(Icons.close),
//                             color: context.colorScheme.onSurface,
//                           ),
//                         ),
//                         Gap(10),
//                         CommonListItemView(),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             )*/
//               : BottomAppBar(
//                 padding: EdgeInsets.zero,
//                 child: Container(
//                   clipBehavior: Clip.hardEdge,
//                   decoration: BoxDecoration(
//                     color: context.colorScheme.onSecondary,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(10),
//                       topRight: Radius.circular(10),
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Color.fromRGBO(0, 0, 0, 0.11),
//                         offset: Offset(0, -2),
//                         blurRadius: 4,
//                         spreadRadius: 2,
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             isMapView = !isMapView;
//                           });
//                         },
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(
//                             vertical: 11.0,
//                             horizontal: 20,
//                           ),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(
//                               vertical: 10.0,
//                               horizontal: 17,
//                             ),
//                             decoration: BoxDecoration(
//                               color: context.colorScheme.surface,
//                               borderRadius: BorderRadius.circular(20),
//                               border: Border.all(
//                                 color: context.colorScheme.onPrimaryFixed,
//                                 width: 1,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Color.fromRGBO(0, 0, 0, 0.15),
//                                   offset: Offset(0, 3),
//                                   blurRadius: 4.2,
//                                   spreadRadius: 0,
//                                 ),
//                               ],
//                             ),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 CommonText.regular(S.current.map_view),
//                                 Gap(6),
//                                 SvgImageFromAsset(
//                                   AppIcons.map,
//                                   height: 24,
//                                   width: 24,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//       body:
//           isMapView == true
//               ? Stack(
//                 // fit: StackFit.passthrough,
//                 clipBehavior: Clip.hardEdge,
//                 alignment: Alignment.center,
//                 children: [
//                   GoogleMap(
//                     mapType: MapType.normal,
//                     myLocationEnabled: true,
//                     zoomControlsEnabled: false,
//                     myLocationButtonEnabled: false,
//                     initialCameraPosition: CameraPosition(
//                       target: LatLng(20.5937, 78.9629),
//                       zoom: 13,
//                     ),
//                     markers: _markers,
//                     onMapCreated: (GoogleMapController controller) {
//                       _mapController.complete(controller);
//                     },
//                   ),
//                   Positioned(
//                     top: 16,
//                     right: 0,
//                     left: 0,
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 11.0),
//                       child: CommonTextField(
//                         hintText: "NB E2A 8T3, 3 Old Cante...",
//                         prefixIcon: Padding(
//                           padding: const EdgeInsets.only(left: 16.0, right: 10),
//                           child: SvgImageFromAsset(AppIcons.locationBlack),
//                         ),
//                       ),
//                     ),
//                   ),
//                   // Positioned(
//                   //   left: 0,
//                   //   bottom: context.bottomPadding + 11, // 👈 push above nav bar
//                   //   // top: 50,
//                   //   // right: 0,
//                   //   // left: 0,
//                   //   child: InkWell(
//                   //     onTap: () {
//                   //       setState(() {
//                   //         isMapView = !isMapView;
//                   //       });
//                   //     },
//                   //     child: Padding(
//                   //       padding: const EdgeInsets.symmetric(horizontal: 11.0),
//                   //       child: Container(
//                   //      //   height: 40,
//                   //         alignment: Alignment.bottomLeft,
//                   //         clipBehavior: Clip.hardEdge,
//                   //         padding: const EdgeInsets.symmetric(
//                   //           vertical: 10.0,
//                   //           horizontal: 17,
//                   //         ),
//                   //         decoration: BoxDecoration(
//                   //           color: context.colorScheme.surface,
//                   //           borderRadius: BorderRadius.circular(20),
//                   //           border: Border.all(
//                   //             color: context.colorScheme.onPrimaryFixed,
//                   //             width: 1,
//                   //           ),
//                   //           boxShadow: [
//                   //             BoxShadow(
//                   //               color: Color.fromRGBO(0, 0, 0, 0.15),
//                   //               offset: Offset(0, 3),
//                   //               blurRadius: 4.2,
//                   //               spreadRadius: 0,
//                   //             ),
//                   //           ],
//                   //         ),
//                   //         child: Row(
//                   //           mainAxisSize: MainAxisSize.min,
//                   //           mainAxisAlignment: MainAxisAlignment.start,
//                   //           children: [
//                   //             CommonText.regular("List View", size: 14),
//                   //             Gap(6),
//                   //             SvgImageFromAsset(
//                   //               AppIcons.listView,
//                   //               height: 17,
//                   //               width: 18,
//                   //             ),
//                   //           ],
//                   //         ),
//                   //       ),
//                   //     ),
//                   //   ),
//                   // ),
//                   isMapView == true && isMarkerTap == false
//                       ? Positioned(
//                         left: 0,
//                         bottom: context.bottomPadding + 11,
//                         child: InkWell(
//                           onTap: () {
//                             setState(() {
//                               isMapView = !isMapView;
//                             });
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 11.0,
//                             ),
//                             child: Container(
//                               height: 40,
//                               clipBehavior: Clip.hardEdge,
//                               padding: const EdgeInsets.symmetric(
//                                 vertical: 10.0,
//                                 horizontal: 17,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: context.colorScheme.surface,
//                                 borderRadius: BorderRadius.circular(20),
//                                 border: Border.all(
//                                   color: context.colorScheme.onPrimaryFixed,
//                                   width: 1,
//                                 ),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Color.fromRGBO(0, 0, 0, 0.15),
//                                     offset: Offset(0, 3),
//                                     blurRadius: 4.2,
//                                     spreadRadius: 0,
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   CommonText.regular("List View", size: 14),
//                                   Gap(6),
//                                   SvgImageFromAsset(
//                                     AppIcons.listView,
//                                     height: 17,
//                                     width: 18,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       )
//                       : Positioned(
//                         bottom: context.bottomPadding,
//                         left: 0,
//                         right: 0,
//                         child: SizedBox(
//                           //  height: MediaQuery.of(context).size.height * 0.27, // 👈 40% of screen height
//                           child: Container(
//                             padding: EdgeInsets.symmetric(horizontal: 21),
//                             clipBehavior: Clip.hardEdge,
//                             decoration: BoxDecoration(
//                               color: context.colorScheme.onSecondary,
//                               borderRadius: BorderRadius.only(
//                                 topLeft: Radius.circular(10),
//                                 topRight: Radius.circular(10),
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Color.fromRGBO(0, 0, 0, 0.11),
//                                   offset: Offset(0, -2),
//                                   blurRadius: 4,
//                                   spreadRadius: 2,
//                                 ),
//                               ],
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: Alignment.topRight,
//                                   child: IconButton(
//                                     onPressed: () {
//                                       isMarkerTap = !isMarkerTap;
//                                       setState(() {});
//                                     },
//                                     icon: Icon(Icons.close),
//                                     color: context.colorScheme.onSurface,
//                                   ),
//                                 ),
//                                 Gap(10),
//
//                                 // 👇 make your list expandable inside
//                                 CommonListItemView(),
//
//                                 Gap(14),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                 ],
//               )
//               : Obx(() {
//                 return (homeController.isUserHomeData.value || controller.currentLatLng.value == null)
//                     ? Center(child: CircularProgressIndicator())
//                     : Column(
//                       children: [
//                         Gap(18),
//                         // Padding(
//                         //   padding: const EdgeInsets.symmetric(horizontal: 18.0),
//                         //   child: CommonTextField(
//                         //     hintText: "NB E2A 8T3, 3 Old Cante...",
//                         //     prefixIcon: Padding(
//                         //       padding: const EdgeInsets.only(left: 16.0, right: 10),
//                         //       child: SvgImageFromAsset(AppIcons.locationBlack),
//                         //     ),
//                         //   ),
//                         // ),
//                         // Gap(18),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 18.0),
//                           child: LocationSearchTextField(
//                             controller: homeController.addressController,
//                             hintText: 'NB E2A 8T3, 3 Old Cante...',
//                             onLocationSelected: (position, address) {
//                               homeController.addressController.text = address;
//                               _updateMarker(position);
//                               _moveCameraToPosition(position);
//
//                               print("Location Search Selected:");
//                               print("Address: $address");
//                               print("Latitude: ${position.latitude}");
//                               print("Longitude: ${position.longitude}");
//
//                               homeController.getUserHomeData(
//                                 position.latitude.toString(),
//                                 position.longitude.toString(),
//                               );
//                             },
//                           ),
//                         ),
//                         Gap(17),
//                         Expanded(
//                           child: ListView.separated(
//                             itemCount: homeController.getUserHomeDataModel.value.data?.length??0,
//                             shrinkWrap: true,
//                             physics: BouncingScrollPhysics(),
//                             itemBuilder: (context, index) {
//                               var userData = homeController.getUserHomeDataModel.value.data?[index];
//                               return InkWell(
//                                 onTap: () {
//                                   // Navigator.push(
//                                   //   context,
//                                   //   MaterialPageRoute(
//                                   //     builder: (_) => BookAnAppointmentView(),
//                                   //   ),
//                                   // );
//                                   Get.to(BookAnAppointmentView(
//                                     id: userData?.id??0,
//                                     name: userData?.name??'',
//                                     address: userData?.address??'',
//                                     distance: userData?.distance??'',
//                                     rating: userData?.rating??0.0,
//                                     imageUrl: userData?.profileImage??'',
//                                     // bookingId: userData?.bookingId,
//                                   ));
//                                 },
//                                 child: Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 20.0,
//                                   ),
//                                   child: CommonListItemView(
//                                     name: userData?.name??'',
//                                     address: userData?.address??'',
//                                     distance: userData?.distance??'',
//                                     rating: userData?.rating??0.0,
//                                     imageUrl: userData?.profileImage??'',
//
//                                   ),
//                                 ),
//                               );
//                             },
//                             separatorBuilder: (context, _) {
//                               return Divider(
//                                 height: 24,
//                                 color: context.colorScheme.secondary,
//                                 thickness: 6,
//                               );
//                             },
//
//                           ),
//                         ),
//                       ],
//                     );
//               }),
//     );
//   }
//
//   Future<void> _moveCameraToPosition(LatLng position) async {
//     if (_mapController.isCompleted) {
//       final mapController = await _mapController.future;
//       mapController.animateCamera(
//         CameraUpdate.newCameraPosition(
//           CameraPosition(target: position, zoom: 14),
//         ),
//       );
//     }
//   }
// }
