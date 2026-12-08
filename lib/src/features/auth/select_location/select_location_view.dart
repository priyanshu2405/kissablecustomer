import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/auth/select_location/location_screen.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:permission_handler/permission_handler.dart';

class SelectLocationView extends StatefulWidget {
  const SelectLocationView({super.key});

  @override
  State<SelectLocationView> createState() => _SelectLocationViewState();
}

class _SelectLocationViewState extends State<SelectLocationView> {
  final Completer<GoogleMapController> _mapController = Completer();
  final Set<Marker> _markers = {};
  LatLng? _currentLatLng;
  TextEditingController addressController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      await openAppSettings().then((value) async{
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

    setState(() {
      _currentLatLng = LatLng(position.latitude, position.longitude);
      _markers.add(
        Marker(
          markerId: MarkerId("current_location"),
          position: _currentLatLng ?? LatLng(20.5937, 78.9629),
          infoWindow: InfoWindow(title: "You are here"),
        ),
      );
    });

    // Move camera to current location
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: _currentLatLng!, zoom: 15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CommonAppBar(
        backIcon: true,
        title: CommonText.regular(
          S.current.select_your_location,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      // body: Stack(
      //   children: [
      //     GoogleMap(
      //       mapType: MapType.normal,
      //       myLocationEnabled: true,
      //       zoomControlsEnabled: false,
      //       myLocationButtonEnabled: true,
      //       initialCameraPosition: CameraPosition(
      //         target: LatLng(
      //           _currentLatLng?.latitude ?? 20.5937,
      //           _currentLatLng?.longitude ?? 78.9629,
      //         ),
      //         // Default (India center) before GPS loads
      //         zoom: 5,
      //       ),
      //       markers: _markers,
      //       onMapCreated: (GoogleMapController controller) {
      //         _mapController.complete(controller);
      //       },
      //     ),
      //     Positioned(
      //       top: 60,
      //       right: 0,
      //       left: 0,
      //       child: Padding(
      //         padding: const EdgeInsets.symmetric(horizontal: 11.0),
      //         child: Container(
      //           padding: EdgeInsets.all(13),
      //           decoration: BoxDecoration(
      //             borderRadius: BorderRadius.circular(6),
      //             color: context.colorScheme.surface,
      //             boxShadow: [
      //               BoxShadow(
      //                 color: Color.fromRGBO(0, 0, 0, 0.07),
      //                 blurRadius: 4,
      //                 spreadRadius: 2,
      //                 offset: Offset(0, 4),
      //               ),
      //             ],
      //           ),
      //           child: Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               CommonText.regular(S.current.select_your_location, size: 16),
      //               Gap(7),
      //               CommonTextField(
      //                 hintText: "NB E2A 8T3, 3 Old Cante...",
      //                 suffixIcon: InkWell(
      //                   onTap: () {
      //                     _getCurrentLocation();
      //                   },
      //                   child: Padding(
      //                     padding: const EdgeInsets.symmetric(horizontal: 16.0),
      //                     child: Container(
      //                       padding: EdgeInsets.all(4),
      //                       height: 24,
      //                       width: 24,
      //                       decoration: BoxDecoration(
      //                         shape: BoxShape.circle,
      //                         color: context.colorScheme.surface,
      //                         boxShadow: [
      //                           BoxShadow(
      //                             color: Color.fromRGBO(0, 0, 0, 0.25),
      //                             blurRadius: 4,
      //                             spreadRadius: 0,
      //                             offset: Offset(0, 1),
      //                           ),
      //                         ],
      //                       ),
      //                       child: Center(
      //                         child: SvgImageFromAsset(AppIcons.location),
      //                       ),
      //                     ),
      //                   ),
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //       ),
      //     ),
      //     Positioned(
      //       bottom: 0,
      //       right: 0,
      //       left: 0,
      //       child: BottomPersistenceButton(
      //         onPressed: () {
      //           Navigator.push(
      //             context,
      //             MaterialPageRoute(builder: (_) => MainView(option: BottomNavigationOption.home,)),
      //           );
      //         },
      //         label: S.current.confirm_and_save.toUpperCase(),
      //       ),
      //     ),
      //   ],
      // ),
      body: LocationSelectionScreen(
        addressController: addressController,
      ),

    );
  }
}
