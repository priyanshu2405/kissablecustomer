

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/theme/theme.dart';
import 'package:kissable_userapp/src/features/auth/select_location/controller.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class LocationSelectionScreen extends StatefulWidget {
  final TextEditingController addressController;

  const LocationSelectionScreen({super.key, required this.addressController});

  @override
  _LocationSelectionScreenState createState() =>
      _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  final CreateNewInspectionController controller = Get.put(
      CreateNewInspectionController());
  final Completer<GoogleMapController> _mapController = Completer();

  // Store selected location data
  LatLng? selectedLocation;
  String selectedAddress = "";

  @override
  void initState() {
    super.initState();
    widget.addressController.clear();
    _initializeMap(); // Call initialize map on init
  }

  @override
  void dispose() {
    widget.addressController.dispose();
    super.dispose();
  }

  Future<void> _initializeMap() async {
    try {
      await _checkAndRequestPermissions();
      await _goToCurrentLocation(); // Call current location method
    } catch (e) {
      debugPrint("Error initializing map: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.current.failedToInitializeMap)),
      );
    }
  }

  Future<void> _checkAndRequestPermissions() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.current.pleaseEnableLocationServices)),
      );
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.current.locationPermissionDenied)),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(S.current.labelLocation),
          action: SnackBarAction(
            label: 'Open Settings',
            onPressed: () => Geolocator.openAppSettings(),
          ),
        ),
      );
      return;
    }
  }

  Future<void> _goToCurrentLocation() async {
    await controller.getCurrentLocation();
    if (controller.currentLatLng.value != null) {
      // Update selected location with current location
      selectedLocation = controller.currentLatLng.value!;
      selectedAddress = controller.propertyAddress.text;
      widget.addressController.text = selectedAddress;

      _updateMarker(controller.currentLatLng.value!);

      if (_mapController.isCompleted) {
        final mapController = await _mapController.future;
        mapController.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: controller.currentLatLng.value!, zoom: 14),
          ),
        );
      }
    }
  }

  void _updateMarker(LatLng position) {
    setState(() {
      // Update selected location data
      selectedLocation = position;
      selectedAddress = widget.addressController.text;

      controller.markers.clear();
      controller.markers.add(
        Marker(
          markerId: MarkerId('selected_location'),
          position: position,
          infoWindow: InfoWindow(title: widget.addressController.text),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    });
    controller.updateSelectedLocation(position, widget.addressController.text);
  }

  // Method to handle confirm button press
  void _onConfirmPressed() {
    if (selectedLocation != null) {
      // debugPrint or use the location data in the format you want
      Map<String, String> locationData = {
        "address": selectedAddress.isNotEmpty
            ? selectedAddress
            : "Unknown Location",
        "latitude": selectedLocation!.latitude.toString(),
        "longitude": selectedLocation!.longitude.toString(),
      };

      // debugPrint the data (you can replace this with your desired action)
      debugPrint("Selected Location Data:");
      debugPrint("Address: ${locationData['address']}");
      debugPrint("Latitude: ${locationData['latitude']}");
      debugPrint("Longitude: ${locationData['longitude']}");
      controller.saveLocation(
          "${locationData['address']}",
          "${locationData['latitude']}",
          "${locationData['longitude']}"
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Obx(() =>
              GoogleMap(
                onMapCreated: (mapController) {
                  _mapController.complete(mapController);
                  // Move camera to current location when map is ready
                  if (controller.currentLatLng.value != null) {
                    mapController.animateCamera(
                      CameraUpdate.newCameraPosition(
                        CameraPosition(
                          target: controller.currentLatLng.value!,
                          zoom: 14,
                        ),
                      ),
                    );
                  }
                },
                initialCameraPosition: const CameraPosition(
                  target: LatLng(0, 0),
                  zoom: 1,
                ),
                markers: controller.markers.toSet(),
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                onTap: (LatLng position) async {
                  final address = await _getAddressFromLatLng(position);
                  widget.addressController.text = address;
                  _updateMarker(position);
                },
              )),
          Positioned(
            top: 60,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 11.0),
              child: Container(
                padding: EdgeInsets.all(13),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: context.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.07),
                      blurRadius: 4,
                      spreadRadius: 2,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText.regular(
                        S.current.select_your_location, size: 16),
                    Gap(7),
                    LocationSearchTextField(
                      controller: widget.addressController,
                      hintText: 'NB E2A 8T3, 3 Old Cante...',
                      onLocationSelected: (position, address) {
                        widget.addressController.text = address;
                        _updateMarker(position);
                        _moveCameraToPosition(position);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Obx(() {
              return BottomPersistenceButton(
                isLoading: controller.isSaveLocation.value,
                onPressed: _onConfirmPressed, // Use the new method
                label: S.current.confirm_and_save.toUpperCase(),
              );
            }),
          ),
        ],
      ),
    );
  }

  Future<void> _moveCameraToPosition(LatLng position) async {
    if (_mapController.isCompleted) {
      final mapController = await _mapController.future;
      mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: position, zoom: 14),
        ),
      );
    }
  }

  Future<String> _getAddressFromLatLng(LatLng position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        // Build a more complete address string
        List<String> addressParts = [];

        if (place.subThoroughfare?.isNotEmpty == true) {
          addressParts.add(place.subThoroughfare!);
        }
        if (place.thoroughfare?.isNotEmpty == true) {
          addressParts.add(place.thoroughfare!);
        }
        if (place.locality?.isNotEmpty == true) {
          addressParts.add(place.locality!);
        }
        if (place.administrativeArea?.isNotEmpty == true) {
          addressParts.add(place.administrativeArea!);
        }
        if (place.country?.isNotEmpty == true) {
          addressParts.add(place.country!);
        }

        String fullAddress = addressParts.join(', ');
        return fullAddress.isNotEmpty ? fullAddress : "Unknown Location";
      }
    } catch (e) {
      debugPrint("Error getting address: $e");
    }
    return "Unknown Location";
  }
}

class LocationSearchTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final Function(LatLng position, String address)? onLocationSelected;
  final bool showCurrentLocationButton;
  final bool enableSpeech;
  final VoidCallback? onMicTap;
  final bool? isListening;

  const LocationSearchTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onLocationSelected,
    this.showCurrentLocationButton = true,
    this.enableSpeech = false,
    this.onMicTap,
    this.isListening,
  });

  @override
  _LocationSearchTextFieldState createState() =>
      _LocationSearchTextFieldState();
}

class _LocationSearchTextFieldState extends State<LocationSearchTextField> {
  final FocusNode _focusNode = FocusNode();
  List<dynamic> _predictions = [];

  Future<void> _getPlaces(String input) async {
    if (input.isEmpty) {
      setState(() => _predictions = []);
      return;
    }

    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=AIzaSyC3Fua0peL61rcDY5KXUMrIeFHPqTwHmTs',
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      setState(() {
        _predictions = json.decode(response.body)['predictions'];
      });
    }
  }

  Future<void> _getPlaceDetails(String placeId) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=AIzaSyC3Fua0peL61rcDY5KXUMrIeFHPqTwHmTs',
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final result = json.decode(response.body)['result'];
      final geometry = result['geometry']['location'];
      final position = LatLng(geometry['lat'], geometry['lng']);
      final address = result['formatted_address'] ??
          _predictions.firstWhere((p) =>
          p['place_id'] == placeId)['description'];

      widget.controller.text = address;
      if (widget.onLocationSelected != null) {
        widget.onLocationSelected!(position, address);
      }
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          decoration: InputDecoration(
            hintText: widget.hintText,
            filled: true,
            hintStyle: TextStyle(
              fontFamily: AppTheme.kFontFamily,
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Theme
                  .of(context)
                  .colorScheme
                  .inverseSurface,
            ),
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            prefixIcon: const Icon(Icons.location_on_outlined, color: Colors.black),
            suffixIcon: widget.controller.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.close, color: Colors.grey),
              onPressed: () {
                widget.controller.clear();
                setState(() => _predictions = []);
              },
            )
                : null,
          ),
          onChanged: _getPlaces,
        ),
        if (_predictions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 2,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: SizedBox(
              height: 200,
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _predictions.length,
                itemBuilder: (context, index) {
                  return Material(
                    color: Colors.transparent,
                    child: ListTile(
                      leading: const Icon(Icons.location_on),
                      title: Text(_predictions[index]['description']),
                      onTap: () {
                        widget.controller.text =
                        _predictions[index]['description'];
                        _getPlaceDetails(_predictions[index]['place_id']);
                        _focusNode.unfocus();
                        setState(() => _predictions = []);
                      },
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}