import 'dart:async';
import 'dart:convert';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:kissable_userapp/controller/home/home_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/common_list_item_view.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/packages/resources/src/theme/theme.dart';
import 'package:kissable_userapp/src/features/auth/select_location/controller.dart';
import 'package:kissable_userapp/src/features/main/home/appointment_book/book_an_appointment_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool isMapView = false;
  final Completer<GoogleMapController> _mapController = Completer();
  late final CreateNewInspectionController controller;

  final Set<Marker> _markers = {};
  final LatLng baseLocation = const LatLng(20.5937, 78.9629);
  bool isMarkerTap = false;
  late final HomeController homeController;

  @override
  void initState() {
    super.initState();
    controller = Get.put(CreateNewInspectionController());
    homeController = Get.put(HomeController());
    _initializeMap();
  }

  LatLng? selectedLocation;
  String selectedAddress = "";

  void _addNearbyMarkers() {
    // Called from async callbacks — the screen may already be gone.
    if (!mounted) return;
    setState(() {
      // Clear existing markers first
      _markers.clear();

      // Add main/base marker (current location)
      if (controller.currentLatLng.value != null) {
        _markers.add(
          Marker(
            markerId: const MarkerId("base"),
            position: controller.currentLatLng.value!,
            infoWindow: InfoWindow(title: "Your Location"),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueBlue,
            ),
            onTap: () {
              setState(() {
                isMarkerTap = true;
              });
            },
          ),
        );
      } else {
        // Fallback to baseLocation if current location is not available
        _markers.add(
          Marker(
            markerId: const MarkerId("base"),
            position: baseLocation,
            infoWindow: const InfoWindow(title: "Center Point"),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueBlue,
            ),
            onTap: () {
              setState(() {
                isMarkerTap = true;
              });
            },
          ),
        );
      }

      // Add markers from API data instead of hardcoded locations
      if (homeController.getUserHomeDataModel.value.data != null) {
        for (
          int i = 0;
          i < homeController.getUserHomeDataModel.value.data!.length;
          i++
        ) {
          var userData = homeController.getUserHomeDataModel.value.data![i];

          // Parse latitude and longitude from API data
          double? lat = double.tryParse(userData.latitude?.toString() ?? '');
          double? lng = double.tryParse(userData.longitude?.toString() ?? '');

          if (lat != null && lng != null) {
            _markers.add(
              Marker(
                markerId: MarkerId("api_location_${userData.id ?? i}"),
                position: LatLng(lat, lng),
                infoWindow: InfoWindow(
                  title: userData.name ?? "Location ${i + 1}",
                  snippet: userData.address ?? "Tap for more details",
                ),
                icon: BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueRed,
                ),
                onTap: () {
                  setState(() {
                    isMarkerTap = true;
                  });
                  // Handle marker tap to show details or navigate
                  _onApiMarkerTap(userData, i);
                },
              ),
            );
          }
        }
      }
    });
  }

  dynamic selectedUserData;


  void _onApiMarkerTap(dynamic userData, int index) {
    debugPrint("Tapped marker for: ${userData?.name ?? 'Location $index'}");

    if (!mounted) return;
    setState(() {
      selectedUserData = userData;
      isMarkerTap = true; // Show the bottom panel
    });
  }

  void _updateMarker(LatLng position) {
    if (!mounted) return;
    setState(() {
      // Update selected location data
      selectedLocation = position;
      selectedAddress = homeController.addressController.text;

      controller.markers.clear();
      controller.markers.add(
        Marker(
          markerId: MarkerId('selected_location'),
          position: position,
          infoWindow: InfoWindow(title: homeController.addressController.text),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    });

    controller.updateSelectedLocation(
      position,
      homeController.addressController.text,
    );

    // debugPrint location data whenever marker is updated
    debugPrint("Selected Location Data:");
    debugPrint("Address: $selectedAddress");
    debugPrint("Latitude: ${position.latitude}");
    debugPrint("Longitude: ${position.longitude}");

    // homeController
    //     .getUserHomeData(
    //       position.latitude.toString(),
    //       position.longitude.toString(),
    //     )
    //     .then((_) {
    //       // After API call completes, refresh the markers with API data
    //       _addNearbyMarkers();
    //     });
    homeController
        .getUserHomeData(
          position.latitude.toString(),
          position.longitude.toString(),
          isRefresh: true, // Add this parameter
        )
        .then((_) {
          // After API call completes, refresh the markers with API data
          _addNearbyMarkers();
        });
  }

  Future<void> _initializeMap() async {
    try {
      await _checkAndRequestPermissions();
      await _goToCurrentLocation(); // Call current location method
    } catch (e) {
      debugPrint("Error initializing map: $e");
      if(!mounted){
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(S.current.failedToInitializeMap)));
    }
  }

  Future<void> _checkAndRequestPermissions() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!mounted) return;
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.current.pleaseEnableLocationServices)),
      );
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (!mounted) return;
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (!mounted) return;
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
    if (!mounted) return;
    if (controller.currentLatLng.value != null) {
      // Update selected location with current location
      selectedLocation = controller.currentLatLng.value!;
      selectedAddress = controller.propertyAddress.text;
      homeController.addressController.text = selectedAddress;

      _updateMarker(controller.currentLatLng.value!);

      // debugPrint current location data
      debugPrint("Current Location Data:");
      debugPrint("Address: $selectedAddress");
      debugPrint("Latitude: ${controller.currentLatLng.value!.latitude}");
      debugPrint("Longitude: ${controller.currentLatLng.value!.longitude}");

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawerDragStartBehavior: DragStartBehavior.down,
      drawerEdgeDragWidth: Get.width,
      endDrawerEnableOpenDragGesture: true,
      resizeToAvoidBottomInset: false,
      bottomNavigationBar:
          isMapView == true
              ? null
              : BottomAppBar(
                padding: EdgeInsets.zero,
                child: Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSecondary,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.11),
                        offset: Offset(0, -2),
                        blurRadius: 4,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            isMapView = !isMapView;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 11.0,
                            horizontal: 20,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10.0,
                              horizontal: 17,
                            ),
                            decoration: BoxDecoration(
                              color: context.colorScheme.surface,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: context.colorScheme.onPrimaryFixed,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Color.fromRGBO(0, 0, 0, 0.15),
                                  offset: Offset(0, 3),
                                  blurRadius: 4.2,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CommonText.regular(S.current.map_view),
                                Gap(6),
                                SvgImageFromAsset(
                                  AppIcons.map,
                                  height: 24,
                                  width: 24,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      body:
          isMapView == true
              ? Stack(
                clipBehavior: Clip.hardEdge,
                alignment: Alignment.center,
                children: [
                  GoogleMap(
                    mapType: MapType.normal,
                    myLocationEnabled: true,
                    zoomControlsEnabled: false,
                    myLocationButtonEnabled: false,
                    initialCameraPosition: CameraPosition(
                      target: LatLng(20.5937, 78.9629),
                      zoom: 13,
                    ),
                    markers: _markers,
                    onMapCreated: (GoogleMapController controller) {
                      if (!_mapController.isCompleted) {
                        _mapController.complete(controller);
                      }
                    },
                    onTap: (LatLng position) async {
                      final address = await _getAddressFromLatLng(position);
                      homeController.addressController.text = address;
                      _updateMarker(position);
                    },
                  ),
                  Positioned(
                    top: 16,
                    right: 0,
                    left: 0,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: HomeLocationSearchTextField(
                        controller: homeController.addressController,
                        hintText: 'NB E2A 8T3, 3 Old Cante...',
                        onLocationSelected: (position, address) {
                          homeController.addressController.text = address;
                          _updateMarker(position);
                          _moveCameraToPosition(position);

                          debugPrint("Location Search Selected:");
                          debugPrint("Address: $address");
                          debugPrint("Latitude: ${position.latitude}");
                          debugPrint("Longitude: ${position.longitude}");

                          // homeController.getUserHomeData(
                          //   position.latitude.toString(),
                          //   position.longitude.toString(),
                          // );
                          homeController.getUserHomeData(
                            position.latitude.toString(),
                            position.longitude.toString(),
                            isRefresh: true, // Add this parameter
                          );
                        },
                      ),
                    ),
                  ),
                  isMapView == true && isMarkerTap == false
                      ? Positioned(
                        left: 0,
                        bottom: context.bottomPadding + 11,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              isMapView = !isMapView;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11.0,
                            ),
                            child: Container(
                              height: 40,
                              clipBehavior: Clip.hardEdge,
                              padding: const EdgeInsets.symmetric(
                                vertical: 10.0,
                                horizontal: 17,
                              ),
                              decoration: BoxDecoration(
                                color: context.colorScheme.surface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: context.colorScheme.onPrimaryFixed,
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromRGBO(0, 0, 0, 0.15),
                                    offset: Offset(0, 3),
                                    blurRadius: 4.2,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CommonText.regular("List View", size: 14),
                                  Gap(6),
                                  SvgImageFromAsset(
                                    AppIcons.listView,
                                    height: 17,
                                    width: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                      : Positioned(
                        bottom: context.bottomPadding,
                        left: 0,
                        right: 0,
                        child: SizedBox(
                          child: InkWell(
                            onTap: () {
                              Get.to(
                                BookAnAppointmentView(
                                  id: selectedUserData?.id ?? 0,
                                  name: selectedUserData?.name ?? '',
                                  address: selectedUserData?.address ?? '',
                                  distance: selectedUserData?.distance ?? '',
                                  rating: selectedUserData?.rating ?? 0.0,
                                  imageUrl:
                                      selectedUserData?.profileImage ?? '',
                                ),
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 21),
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                color: context.colorScheme.onSecondary,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromRGBO(0, 0, 0, 0.11),
                                    offset: Offset(0, -2),
                                    blurRadius: 4,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: IconButton(
                                      onPressed: () {
                                        isMarkerTap = !isMarkerTap;
                                        setState(() {});
                                      },
                                      icon: Icon(Icons.close),
                                      color: context.colorScheme.onSurface,
                                    ),
                                  ),
                                  Gap(10),
                                  selectedUserData != null
                                      ? CommonListItemView(
                                        name: selectedUserData.name ?? '',
                                        address: selectedUserData.address ?? '',
                                        distance:
                                            selectedUserData.distance ?? '',
                                        rating: selectedUserData.rating ?? 0.0,
                                        imageUrl:
                                            selectedUserData.profileImage ?? '',
                                      )
                                      : Center(
                                        child: Text("No details available"),
                                      ),
                                  Gap(14),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                ],
              )
              : Obx(() {
                return (homeController.isUserHomeData.value ||
                        controller.currentLatLng.value == null)
                    ? Center(child: CircularProgressIndicator())
                    : Column(
                      children: [
                        Gap(18),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: HomeLocationSearchTextField(
                            controller: homeController.addressController,
                            hintText: 'NB E2A 8T3, 3 Old Cante...',
                            onLocationSelected: (position, address) {
                              homeController.addressController.text = address;
                              _updateMarker(position);
                              _moveCameraToPosition(position);

                              debugPrint("Location Search Selected:");
                              debugPrint("Address: $address");
                              debugPrint("Latitude: ${position.latitude}");
                              debugPrint("Longitude: ${position.longitude}");

                              homeController.getUserHomeData(
                                position.latitude.toString(),
                                position.longitude.toString(),
                              );
                            },
                          ),
                        ),
                        Gap(17),
                        // Expanded(
                        //   child: ListView.separated(
                        //     itemCount:
                        //         homeController
                        //             .getUserHomeDataModel
                        //             .value
                        //             .data
                        //             ?.length ??
                        //         0,
                        //     shrinkWrap: true,
                        //     physics: BouncingScrollPhysics(),
                        //     itemBuilder: (context, index) {
                        //       var userData =
                        //           homeController
                        //               .getUserHomeDataModel
                        //               .value
                        //               .data?[index];
                        //       return InkWell(
                        //         onTap: () {
                        //           Get.to(
                        //             BookAnAppointmentView(
                        //               id: userData?.id ?? 0,
                        //               name: userData?.name ?? '',
                        //               address: userData?.address ?? '',
                        //               distance: userData?.distance ?? '',
                        //               rating: userData?.rating ?? 0.0,
                        //               imageUrl: userData?.profileImage ?? '',
                        //             ),
                        //           );
                        //         },
                        //         child: Padding(
                        //           padding: const EdgeInsets.symmetric(
                        //             horizontal: 20.0,
                        //           ),
                        //           child: CommonListItemView(
                        //             name: userData?.name ?? '',
                        //             address: userData?.address ?? '',
                        //             distance: userData?.distance ?? '',
                        //             rating: userData?.rating ?? 0.0,
                        //             imageUrl: userData?.profileImage ?? '',
                        //           ),
                        //         ),
                        //       );
                        //     },
                        //     separatorBuilder: (context, _) {
                        //       return Divider(
                        //         height: 24,
                        //         color: context.colorScheme.secondary,
                        //         thickness: 6,
                        //       );
                        //     },
                        //   ),
                        // ),
                        Expanded(
                          child: Obx(() {
                            final userHomeData = homeController.getUserHomeDataModel.value;
                            debugPrint("message : ${userHomeData.message}");
                            final dataList = userHomeData.data ?? [];
                            return NotificationListener<ScrollNotification>(
                              onNotification: (ScrollNotification scrollInfo) {
                                // Check if user scrolled to near the bottom (80% of max scroll)
                                if (scrollInfo.metrics.pixels >=
                                    scrollInfo.metrics.maxScrollExtent * 0.8) {
                                  // Only load more if we have more data, not already loading, and not on initial load
                                  if (homeController.hasMoreData.value &&
                                      !homeController.isLoadingMore.value &&
                                      !homeController.isUserHomeData.value) {
                                    homeController.loadMoreData();
                                  }
                                }
                                return false;
                              },
                              child:
                                  (dataList.isEmpty)
                                      ? Center(child: Text(userHomeData.message ?? "No data found"))
                                      : ListView.separated(
                                        itemCount:
                                            homeController
                                                .getUserHomeDataModel
                                                .value
                                                .data
                                                ?.length ??
                                            0,
                                        shrinkWrap: true,
                                        physics:
                                            const AlwaysScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          var userData =
                                              homeController
                                                  .getUserHomeDataModel
                                                  .value
                                                  .data?[index];

                                          return Column(
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  Get.to(
                                                    BookAnAppointmentView(
                                                      id: userData?.id ?? 0,
                                                      name:
                                                          userData?.name ?? '',
                                                      address:
                                                          userData?.address ??
                                                          '',
                                                      distance:
                                                          userData?.distance ??
                                                          '',
                                                      rating:
                                                          userData?.rating ??
                                                          0.0,
                                                      imageUrl:
                                                          userData
                                                              ?.profileImage ??
                                                          '',
                                                    ),
                                                  );
                                                },
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 20.0,
                                                      ),
                                                  child: CommonListItemView(
                                                    name: userData?.name ?? '',
                                                    address:
                                                        userData?.address ?? '',
                                                    distance: "${userData?.distance ?? ''} ${S.current.km_away}",
                                                    rating:
                                                        userData?.rating ?? 0.0,
                                                    imageUrl:
                                                        userData
                                                            ?.profileImage ??
                                                        '',
                                                  ),
                                                ),
                                              ),
                                              // Show loading indicator at the end of list
                                              if (index ==
                                                  (homeController
                                                              .getUserHomeDataModel
                                                              .value
                                                              .data
                                                              ?.length ??
                                                          0) -
                                                      1)
                                                Obx(() {
                                                  if (homeController
                                                      .isLoadingMore
                                                      .value) {
                                                    return const Padding(
                                                      padding: EdgeInsets.all(
                                                        16.0,
                                                      ),
                                                      child: Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      ),
                                                    );
                                                  }
                                                  return const SizedBox.shrink();
                                                }),
                                            ],
                                          );
                                        },
                                        separatorBuilder: (context, index) {
                                          return Divider(
                                            height: 24,
                                            color:
                                                context.colorScheme.secondary,
                                            thickness: 6,
                                          );
                                        },
                                      ),
                            );
                          }),
                        ),
                        Gap(17),
                      ],
                    );
              }),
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

class HomeLocationSearchTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final Function(LatLng position, String address)? onLocationSelected;
  final bool showCurrentLocationButton;
  final bool enableSpeech;
  final VoidCallback? onMicTap;
  final bool? isListening;

  const HomeLocationSearchTextField({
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
  _HomeLocationSearchTextFieldState createState() =>
      _HomeLocationSearchTextFieldState();
}

class _HomeLocationSearchTextFieldState
    extends State<HomeLocationSearchTextField> {
  final FocusNode _focusNode = FocusNode();
  List<dynamic> _predictions = [];
  bool _isLoading = false;

  Future<void> _getPlaces(String input) async {
    if (input.isEmpty) {
      setState(() => _predictions = []);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=AIzaSyC3Fua0peL61rcDY5KXUMrIeFHPqTwHmTs',
      );

      final response = await http.get(url);
      if (!mounted) return;
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _predictions = data['predictions'] ?? [];
        });
      }
    } catch (e) {
      debugPrint("Error fetching places: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _getPlaceDetails(String placeId) async {
    setState(() => _isLoading = true);

    try {
      final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=AIzaSyC3Fua0peL61rcDY5KXUMrIeFHPqTwHmTs',
      );

      final response = await http.get(url);
      if (!mounted) return;
      if (response.statusCode == 200) {
        final result = json.decode(response.body)['result'];
        final geometry = result['geometry']['location'];
        final position = LatLng(geometry['lat'], geometry['lng']);
        final address =
            result['formatted_address'] ??
            _predictions.firstWhere(
              (p) => p['place_id'] == placeId,
            )['description'];

        widget.controller.text = address;
        if (widget.onLocationSelected != null) {
          widget.onLocationSelected!(position, address);
        }

        setState(() => _predictions = []);
        _focusNode.unfocus();
      }
    } catch (e) {
      debugPrint("Error fetching place details: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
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
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.07),
                blurRadius: 4,
                spreadRadius: 2,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            decoration: InputDecoration(
              hintText: widget.hintText,
              filled: true,
              hintStyle: TextStyle(
                fontFamily: AppTheme.kFontFamily,
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Theme.of(context).colorScheme.inverseSurface,
              ),
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              prefixIcon: const Icon(
                Icons.location_on_outlined,
                color: Colors.black,
              ),
              suffixIcon:
                  _isLoading
                      ? Container(
                        width: 20,
                        height: 20,
                        padding: const EdgeInsets.all(12),
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      )
                      : widget.controller.text.isNotEmpty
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
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _predictions.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text(_predictions[index]['description']),
                    onTap: () {
                      _getPlaceDetails(_predictions[index]['place_id']);
                    },
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
