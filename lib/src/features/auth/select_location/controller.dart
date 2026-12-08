import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart'; // Add this import
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class CreateNewInspectionController extends GetxController {
  TextEditingController clientName = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController propertyName = TextEditingController();
  TextEditingController propertyAddress = TextEditingController();
  TextEditingController description = TextEditingController();
  Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  Rx<TimeOfDay?> selectedTime = Rx<TimeOfDay?>(null);
  final inspectionDateController = TextEditingController();
  final inspectionTimeController = TextEditingController();

  final GlobalKey<FormState> formKeyCreateForm = GlobalKey<FormState>();

  Rx<LatLng?> currentLatLng = Rx<LatLng?>(null);
  RxSet<Marker> markers = <Marker>{}.obs;
  Position? position;
  Completer<GoogleMapController> mapController = Completer();
  bool mapReady = false;
  RxBool isSaveLocation = false.obs;

  void updateSelectedLocation(LatLng? location, String? address) {
    if (location != null) {
      currentLatLng.value = location;
      position = Position(
        latitude: location.latitude,
        longitude: location.longitude,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        heading: 0,
        speed: 0,
        speedAccuracy: 0,
        altitudeAccuracy: 0,
        headingAccuracy: 0,
      );
      markers.clear();
      markers.add(
        Marker(
          markerId: const MarkerId('selected_location'),
          position: location,
          infoWindow: const InfoWindow(title: 'Selected Location'),
        ),
      );
      if (mapReady && mapController.isCompleted) {
        mapController.future.then((controller) {
          controller.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: location, zoom: 14.4746),
            ),
          );
        });
      }
    }
    if (address != null) {
      propertyAddress.text = address;
    }
  }

  // Helper method to get address from coordinates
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

  Future<void> getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission != LocationPermission.always &&
            permission != LocationPermission.whileInUse) {
          return;
        }
      }
      position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
      );

      currentLatLng.value = LatLng(
        position?.latitude ?? 13.984595559596066,
        position?.longitude ?? 132.48933690442954,
      );

      // Fetch and set the address for the current location
      if (currentLatLng.value != null) {
        String address = await _getAddressFromLatLng(currentLatLng.value!);
        propertyAddress.text = address;
      }

      markers.clear();
      markers.add(
        Marker(
          markerId: MarkerId('current_location'),
          position: currentLatLng.value!,
          infoWindow: InfoWindow(title: "You're here"),
        ),
      );

      update();

      if (mapReady && mapController.isCompleted) {
        final controller = await mapController.future;
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: LatLng(
                position?.latitude ?? 0.0,
                position?.longitude ?? 0.0,
              ),
              zoom: 14.4746,
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("Location error: $e");
    }
  }

  Future<void> saveLocation(String address,String latitude,String longitude) async {
    isSaveLocation.value = true; // Start loading

    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'save-location',
        body: {
          "address": address,
          "latitude": latitude,
          "longitude": longitude,
        },
        // isShow: true,
      );

      debugPrint("message: ${response['message']}");
      if (response['status'] == true) {
        debugPrint("status : ${response['status']}");
        Get.to(() => MainView(option: BottomNavigationOption.home));
      } else {
        // Handle case when API doesn't return expected data
        Get.snackbar(
          S.current.error,
          "${response["error_message"]}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("Error in resendOtp: $e"); // Updated error message
      Get.snackbar(
        S.current.error,
        "$e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isSaveLocation.value = false; // Stop loading in all cases
    }
  }
}
