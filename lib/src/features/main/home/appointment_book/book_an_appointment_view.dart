import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kissable_userapp/controller/book_an_appointment_view/book_an_appointment_view_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/model/get_available_slot/get_available_slot_model.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_list_item_view.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'dart:ui' as ui;

import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class BookAnAppointmentView extends StatefulWidget {
  final String? name;
  final int? id;
  final int? bookingId;
  final String? imageUrl;
  final double? rating;
  final String? address;
  final dynamic distance;
  final bool? checkButton;

  const BookAnAppointmentView({
    super.key,
    this.name,
    this.imageUrl,
    this.rating,
    this.address,
    this.distance,
    this.id,
    this.bookingId,
    this.checkButton,
  });

  @override
  State<BookAnAppointmentView> createState() => _BookAnAppointmentViewState();
}

class _BookAnAppointmentViewState extends State<BookAnAppointmentView> {
  final BookAnAppointmentViewController controller = Get.put(
    BookAnAppointmentViewController(),
  );

  // @override
  // void initState() {
  //   controller.getBookingFormData(widget.id ?? 0, widget.bookingId ?? 0);
  //   // Slots are fetched by getAvailableDates() once the first bookable date
  //   // is known — never for a date the host is unavailable on.
  //   controller.getAvailableDates(widget.id ?? 0, widget.bookingId ?? 0);
  //   debugPrint("id : ${widget.id}");
  //   debugPrint("bookingId : ${widget.bookingId}");
  //   super.initState();
  // }
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // In edit mode this first reloads the saved agreement, so the pet forms,
      // date and slots below are rebuilt from it.
      controller.loadBookingScreen(
        widget.id ?? 0,
        widget.bookingId ?? 0,
        isEdit: widget.checkButton == true || (widget.bookingId ?? 0) > 0,
      );

      debugPrint("id : ${widget.id}");
      debugPrint("bookingId : ${widget.bookingId}");
    });
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.book_appointment,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: Obx(() {
        return BottomPersistenceButton(
          isLoading:
              widget.checkButton == true
                  ? controller.isEditBookNow.value
                  : controller.isBookNow.value,
          onPressed: () {
            requireLogin(() {
              widget.checkButton == true
                  ? controller.editBooking(widget.id, widget.bookingId)
                  : controller.bookNow(
                    widget.id,
                    widget.name ?? '',
                    widget.address ?? '',
                    widget.distance ?? '',
                    widget.rating ?? 0.0,
                    widget.imageUrl ?? '',
                  );
            });
          },
          label:
              widget.checkButton == true
                  ? S.current.update_book_now
                  : S.current.book_now.toUpperCase(),
        );
      }),
      body: Obx(() {
        return (controller.isBookingFormData.value)
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(23),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: CommonListItemView(
                      name:
                          widget.name ??
                          controller
                              .getBookingFormDataModel
                              .value
                              .data
                              ?.hostName ??
                          "",
                      address:
                          widget.address ??
                          controller
                              .getBookingFormDataModel
                              .value
                              .data
                              ?.address ??
                          "",
                      distance:
                          (widget.distance == "" || controller.getBookingFormDataModel.value.data?.distance == "")
                              ? ""
                              : "${widget.distance ?? controller.getBookingFormDataModel.value.data?.distance ?? ""} ${S.current.km_away}",
                      rating:
                          (widget.rating ??
                                  controller
                                      .getBookingFormDataModel
                                      .value
                                      .data
                                      ?.hostRating)
                              ?.toDouble(),
                      imageUrl:
                          widget.imageUrl ??
                          controller
                              .getBookingFormDataModel
                              .value
                              .data
                              ?.profileImage ??
                          "",
                    ),
                  ),
                  Gap(19),
                  Divider(
                    height: 24,
                    color: context.colorScheme.secondary,
                    thickness: 6,
                  ),
                  Gap(20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: buildPriceSummary(),
                  ),
                  Gap(23),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildPetForms(),
                        Gap(20),
                        CommonText.medium(
                          // "Choose your preferred city",
                          S.current.choose_preferred_city,
                          size: 14,
                        ),
                        Gap(7),
                        // Obx(() {
                        //   return DropdownButtonFormField<String>(
                        //     value: controller.selectedCity.value,
                        //     iconEnabledColor: context.colorScheme.onSurface,
                        //     iconSize: 30,
                        //     hint: CommonText.regular(S.current.please_select_city),
                        //     items:
                        //     controller.cities.map((city) {
                        //       return DropdownMenuItem<String>(
                        //         value: city.name,
                        //         child: CommonText.regular("${city.name}", size: 14),
                        //       );
                        //     }).toList(),
                        //     onChanged: (value) {
                        //       setState(() {
                        //         controller.selectedCity.value = value;
                        //       });
                        //     },
                        //   );
                        // }),
                        Obx(() {
                          return DropdownButtonFormField<int>(
                            value:
                                controller.selectedCityId.value != 0
                                    ? controller.selectedCityId.value
                                    : null,
                            iconEnabledColor: context.colorScheme.onSurface,
                            iconSize: 30,
                            hint: CommonText.regular(
                              S.current.please_select_city,
                            ),
                            validator: (value) {
                              if (value == null || value == 0) {
                                return S.current.please_select_city;
                              }
                              return null;
                            },
                            items:
                                controller.cities.map((city) {
                                  return DropdownMenuItem<int>(
                                    value: city.id, // Use city ID as value
                                    child: CommonText.regular(
                                      city.name ?? "Unknown City",
                                      size: 14,
                                    ), // Display city name
                                  );
                                }).toList(),
                            onChanged: (int? cityId) {
                              if (cityId != null) {
                                setState(() {
                                  controller.selectedCityId.value = cityId;
                                  // Also update the name for display purposes
                                  final selectedCity = controller.cities
                                      .firstWhereOrNull(
                                        (city) => city.id == cityId,
                                      );
                                  controller.selectedCity.value =
                                      selectedCity?.name;
                                });
                                debugPrint(
                                  "City selected - ID: $cityId, Name: ${controller.selectedCity.value}",
                                );
                              }
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                  Gap(20),
                  HorizontalWeekPicker(
                    id: widget.id,
                    bookingId: widget.bookingId,
                  ),
                  Gap(40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Divider(
                          thickness: 1,
                          color: context.colorScheme.onPrimaryContainer,
                        ),
                        Gap(47),
                        // CommonText.medium("Morning Slots", size: 14),
                        // Gap(17),
                        // Wrap(
                        //   spacing: 15,
                        //   runSpacing: 18,
                        //   clipBehavior: Clip.hardEdge,
                        //   crossAxisAlignment: WrapCrossAlignment.start,
                        //   alignment: WrapAlignment.center,
                        //   textDirection: ui.TextDirection.ltr,
                        //   children:
                        //   controller.morningSlots.map((time) {
                        //     return InkWell(
                        //       onTap: () {
                        //         setState(() {
                        //           controller.selectTimeSlots = time;
                        //         });
                        //       },
                        //       child: Container(
                        //         padding: EdgeInsets.symmetric(
                        //           vertical: 10,
                        //           horizontal: 20,
                        //         ),
                        //         decoration: BoxDecoration(
                        //           color:
                        //           controller.selectTimeSlots == time
                        //               ? context
                        //               .colorScheme
                        //               .onTertiaryContainer
                        //               : context
                        //               .colorScheme
                        //               .onSecondaryFixed,
                        //           borderRadius: BorderRadius.circular(6),
                        //           border: Border.all(
                        //             color:
                        //             controller.selectTimeSlots == time
                        //                 ? context
                        //                 .colorScheme
                        //                 .onSurfaceVariant
                        //                 : context.colorScheme.primary,
                        //             width: 1,
                        //           ),
                        //         ),
                        //         child: CommonText.medium(
                        //           time,
                        //           size: 14,
                        //           color:
                        //           controller.selectTimeSlots == time
                        //               ? context
                        //               .colorScheme
                        //               .onInverseSurface
                        //               : context.colorScheme.primary,
                        //         ),
                        //       ),
                        //     );
                        //   }).toList(),
                        // ),
                        // Gap(35),
                        // CommonText.medium("Afternoon Slots", size: 14),
                        buildTimeSlotSection(),
                        Gap(17),
                        // Wrap(
                        //   spacing: 15,
                        //   runSpacing: 18,
                        //   runAlignment: WrapAlignment.spaceBetween,
                        //   clipBehavior: Clip.hardEdge,
                        //   crossAxisAlignment: WrapCrossAlignment.start,
                        //   alignment: WrapAlignment.center,
                        //   textDirection: ui.TextDirection.ltr,
                        //   children:
                        //   controller.afterNoonSlots.map((time) {
                        //     return InkWell(
                        //       onTap: () {
                        //         setState(() {
                        //           controller.selectTimeSlots = time;
                        //         });
                        //       },
                        //       child: Container(
                        //         padding: EdgeInsets.symmetric(
                        //           vertical: 10,
                        //           horizontal: 20,
                        //         ),
                        //         decoration: BoxDecoration(
                        //           color:
                        //           controller.selectTimeSlots == time
                        //               ? context
                        //               .colorScheme
                        //               .onTertiaryContainer
                        //               : context
                        //               .colorScheme
                        //               .onSecondaryFixed,
                        //           borderRadius: BorderRadius.circular(6),
                        //           border: Border.all(
                        //             color:
                        //             controller.selectTimeSlots == time
                        //                 ? context
                        //                 .colorScheme
                        //                 .onSurfaceVariant
                        //                 : context.colorScheme.primary,
                        //             width: 1,
                        //           ),
                        //         ),
                        //         child: CommonText.medium(
                        //           time,
                        //           size: 14,
                        //           color:
                        //           controller.selectTimeSlots == time
                        //               ? context
                        //               .colorScheme
                        //               .onInverseSurface
                        //               : context.colorScheme.primary,
                        //         ),
                        //       ),
                        //     );
                        //   }).toList(),
                        // ),
                        // Gap(10),
                      ],
                    ),
                  ),
                ],
              ),
            );
      }),
    );
  }

  bool get isEditFlow => widget.checkButton == true;

  String _money(num? value) => "\$${(value ?? 0).toStringAsFixed(2)}";

  Widget _amountRow(
    String label,
    String value, {
    bool highlight = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child:
                highlight
                    ? CommonText.medium(
                      label,
                      size: 15,
                      color: context.colorScheme.inversePrimary,
                    )
                    : CommonText.regular(
                      label,
                      size: 15,
                      color: context.colorScheme.inversePrimary,
                    ),
          ),
          CommonText.medium(
            value,
            size: 15,
            color: context.colorScheme.inversePrimary,
          ),
        ],
      ),
    );
  }

  /// Every amount from `get_booking_form_data` is per pet, so the order lines
  /// are those amounts multiplied by the number of pets on the form.
  Widget buildPriceSummary() {
    return Obx(() {
      final data = controller.getBookingFormDataModel.value.data;
      final petCount = controller.petCount;

      return Column(
        children: [
          _amountRow(
            "${S.current.price} : ",
            "${_money(data?.price)} ${S.current.per_pet}",
          ),
          _amountRow(
            "${S.current.tax_price} : ",
            "${_money(data?.taxPrice)} (${data?.taxPercentage ?? 0}%) ${S.current.per_pet}",
          ),
          _amountRow(
            "${S.current.total} : ",
            "${_money(data?.priceTotal)} ${S.current.per_pet}",
          ),
          Divider(thickness: 1, color: context.colorScheme.onPrimaryContainer),
          _amountRow("${S.current.pets_label} : ", "$petCount"),
          _amountRow(
            "${S.current.order_total} : ",
            _money(controller.orderTotal),
            highlight: true,
          ),
          // if ((data?.hostAdvanceAmount ?? 0) > 0)
          //   _amountRow(
          //     "${S.current.payable_now_deposit} : ",
          //     _money(controller.advancePayable),
          //     highlight: true,
          //   ),
        ],
      );
    });
  }

  Widget buildPetForms() {
    return Obx(() {
      final entries = controller.petEntries;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) Gap(24),
            _buildPetCard(entries[i], i),
          ],
        ],
      );
    });
  }

  /// Adds/removes a pet card. A focused field must release focus first: the
  /// focus scope keeps a reference to its element, and tearing that element out
  /// of the tree in the same frame corrupts the scope's dependents.
  void _mutatePets(VoidCallback action) {
    FocusManager.instance.primaryFocus?.unfocus();
    action();
  }

  /// Square action button used by the Pet Details header — icon only.
  Widget _petActionButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: context.colorScheme.primary,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Icon(
              icon,
              size: 25,
              color: context.colorScheme.secondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPetCard(PetFormEntry entry, int index) {
    return Column(
      // Identity follows the entry, not its position, so removing a pet in the
      // middle doesn't hand its text fields to the pet below it.
      key: ObjectKey(entry),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: CommonText.medium(
                S.current.pet_details_number(index + 1),
                size: 14,
              ),
            ),
            // Editing an existing booking still touches a single pet.
            if (!isEditFlow)
              // First card adds a pet, every other card removes itself.
              index == 0
                  ? _petActionButton(
                    icon: Icons.add,
                    onTap: () => _mutatePets(controller.addPet),
                  )
                  : _petActionButton(
                    icon: Icons.remove,
                    onTap: () => _mutatePets(() => controller.removePetAt(index)),
                  ),
          ],
        ),
        Gap(7),
        CommonText.medium(S.current.pet_type, size: 14),
        Gap(7),
        Obx(() {
          final petTypeId = entry.petTypeId.value;
          // A restored pet type can arrive before the options do; showing it
          // before then would trip the dropdown's "exactly one item" assert.
          final hasOption = controller.pets.any((pet) => pet.id == petTypeId);

          return DropdownButtonFormField<int>(
            value: hasOption ? petTypeId : null,
            iconEnabledColor: context.colorScheme.onSurface,
            iconSize: 30,
            hint: CommonText.regular(S.current.please_select_pet),
            validator: (value) {
              if (value == null || value == 0) {
                return S.current.please_select_pet;
              }
              return null;
            },
            items:
                controller.pets.map((pet) {
                  return DropdownMenuItem<int>(
                    value: pet.id, // Use pet ID as value
                    child: CommonText.regular(
                      pet.name ?? "Unknown Pet",
                      size: 14,
                    ), // Display pet name
                  );
                }).toList(),
            onChanged: (int? petId) {
              if (petId == null) return;
              entry.petTypeId.value = petId;
              if (index == 0) {
                // The edit flow still books through selectedPetId.
                controller.selectedPetId.value = petId;
                controller.selectedPet.value =
                    controller.pets
                        .firstWhereOrNull((pet) => pet.id == petId)
                        ?.name;
              }
              debugPrint("Pet ${index + 1} selected - ID: $petId");
            },
          );
        }),
        Gap(18),
        CommonTextField(
          hintText: S.current.enter_pet_name,
          labelText: S.current.pet_name,
          eCommerce: true,
          controller: entry.nameController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.current.enter_pet_name;
            }
            return null;
          },
        ),
        Gap(18),
        CommonTextField(
          hintText: S.current.enter_age,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: 2,
          eCommerce: true,
          labelText: S.current.age,
          controller: entry.ageController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.current.enter_age;
            }
            return null;
          },
        ),
        Gap(18),
        CommonTextField(
          hintText: S.current.enter_breed,
          labelText: S.current.breed,
          controller: entry.breedController,
          eCommerce: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.current.enter_breed;
            }
            return null;
          },
        ),
        Gap(18),
        CommonTextField(
          hintText: S.current.enter_here,
          labelText: S.current.any_health_issues,
          controller: entry.healthController,
          eCommerce: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.current.enter_here;
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget buildTimeSlotSection1() {
    return Obx(() {
      if (controller.isAvailableSlot.value) {
        return Center(child: CircularProgressIndicator());
      }

      if (controller.getAvailableSlotModel.value.data?.slots == null) {
        return Center(child: CommonText.medium(S.current.no_slots_available));
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Morning Slots
          if (controller.getAvailableSlotsByPeriod('morning').isNotEmpty) ...[
            CommonText.medium("Morning Slots", size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('morning')),
            Gap(35),
          ],

          // Afternoon Slots
          if (controller.getAvailableSlotsByPeriod('afternoon').isNotEmpty) ...[
            CommonText.medium("Afternoon Slots", size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('afternoon')),
            Gap(35),
          ],

          // Evening Slots
          if (controller.getAvailableSlotsByPeriod('evening').isNotEmpty) ...[
            CommonText.medium("Evening Slots", size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('evening')),
            Gap(35),
          ],

          // Night Slots
          if (controller.getAvailableSlotsByPeriod('night').isNotEmpty) ...[
            CommonText.medium("Night Slots", size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('night')),
            Gap(10),
          ],
        ],
      );
    });
  }

  Widget buildTimeSlotSection() {
    return Obx(() {
      if (controller.isAvailableDates.value ||
          controller.isAvailableSlot.value) {
        return Center(child: CircularProgressIndicator());
      }

      // No bookable date at all → nothing to show for slots either.
      if (controller.availableDates.isEmpty) {
        return Center(
          child: CommonText.medium(S.current.no_available_dates),
        );
      }

      // Check if slots data is null or if all time periods are empty
      final slots = controller.getAvailableSlotModel.value.data?.slots;
      if (slots == null) {
        return Center(child: CommonText.medium(S.current.no_slots_available));
      }

      // Check if all time periods are empty
      final hasAnySlots =
          (slots.morning?.isNotEmpty ?? false) ||
          (slots.afternoon?.isNotEmpty ?? false) ||
          (slots.evening?.isNotEmpty ?? false) ||
          (slots.night?.isNotEmpty ?? false);

      if (!hasAnySlots) {
        return Center(child: CommonText.medium(S.current.no_slots_available));
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // One slot per pet — tell the user how many are still missing.
          if (!isEditFlow && controller.petCount > 1) ...[
            CommonText.medium(
              S.current.select_slot_for_each_pet(
                controller.selectedTimeSlots.length,
                controller.petCount,
              ),
              size: 14,
              color: context.colorScheme.inversePrimary,
            ),
            Gap(20),
          ],

          // Morning Slots
          if (controller.getAvailableSlotsByPeriod('morning').isNotEmpty) ...[
            CommonText.medium(S.current.morning_slots, size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('morning')),
            Gap(35),
          ],

          // Afternoon Slots
          if (controller.getAvailableSlotsByPeriod('afternoon').isNotEmpty) ...[
            CommonText.medium(S.current.afternoon_slots, size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('afternoon')),
            Gap(35),
          ],

          // Evening Slots
          if (controller.getAvailableSlotsByPeriod('evening').isNotEmpty) ...[
            CommonText.medium(S.current.evening_slots, size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('evening')),
            Gap(35),
          ],

          // Night Slots
          if (controller.getAvailableSlotsByPeriod('night').isNotEmpty) ...[
            CommonText.medium(S.current.night_slots, size: 14),
            Gap(17),
            _buildSlotWrap(controller.getAvailableSlotsByPeriod('night')),
            Gap(10),
          ],

          // Show message if no slots for this specific date
          if (!hasAnySlots) ...[
            Gap(20),
            Center(child: CommonText.medium(S.current.no_slots_available)),
            Gap(20),
          ],
        ],
      );
    });
  }

  Widget _buildSlotWrap(List<Afternoon> timeSlots) {
    return Wrap(
      spacing: 15,
      runSpacing: 18,
      clipBehavior: Clip.hardEdge,
      crossAxisAlignment: WrapCrossAlignment.start,
      alignment: WrapAlignment.start,
      textDirection: ui.TextDirection.ltr,
      children:
          timeSlots.map((timeSlot) {
            final selectionIndex = controller.slotSelectionIndex(timeSlot);

            return InkWell(
              splashColor: Colors.transparent,
              onTap: () {
                // Allow selection if:
                // 1. Slot is available and not booked, OR
                // 2. It's the original booked slot in edit mode
                bool canSelect =
                    (timeSlot.available == true && timeSlot.book != true) ||
                    (controller.isEditMode.value && timeSlot.book == true);

                if (canSelect) {
                  controller.toggleTimeSlot(timeSlot);
                  debugPrint(
                    "selected slot ids: ${controller.selectedTimeSlots.map((s) => s.id).toList()}",
                  );
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                decoration: BoxDecoration(
                  color: _getSlotBackgroundColor(timeSlot),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: _getSlotBorderColor(timeSlot),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommonText.medium(
                      "${timeSlot.time}",
                      size: 14,
                      color: _getSlotTextColor(timeSlot),
                    ),
                    // With more than one pet the badge shows which pet slot this is.
                    if (selectionIndex != null && controller.petCount > 1) ...[
                      Gap(6),
                      CommonText.medium(
                        "#$selectionIndex",
                        size: 12,
                        color: _getSlotTextColor(timeSlot),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
    );
  }

  Color _getSlotBackgroundColor(Afternoon timeSlot) {
    if (controller.isSlotSelected(timeSlot)) {
      // Selected (whether booked or available)
      return context.colorScheme.onTertiaryContainer;
    } else if (timeSlot.book == true) {
      // Booked but not selected
      return Colors.red.withOpacity(0.1); // Light red for booked
    } else if (timeSlot.available != true) {
      // Not available - disabled color
      return Colors.grey.withOpacity(0.1);
    } else {
      // Available but not selected
      return context.colorScheme.onSecondaryFixed;
    }
  }

  Color _getSlotBorderColor(Afternoon timeSlot) {
    if (controller.isSlotSelected(timeSlot)) {
      return context.colorScheme.onSurfaceVariant;
    } else if (timeSlot.book == true) {
      return Colors.red; // Red border for booked slots
    } else if (timeSlot.available != true) {
      return Colors.grey;
    } else {
      return context.colorScheme.primary;
    }
  }

  Color _getSlotTextColor(Afternoon timeSlot) {
    if (controller.isSlotSelected(timeSlot)) {
      return context.colorScheme.onInverseSurface;
    } else if (timeSlot.book == true) {
      return Colors.red; // Red text for booked slots
    } else if (timeSlot.available != true) {
      return Colors.grey;
    } else {
      return context.colorScheme.primary;
    }
  }
}

class HorizontalWeekPicker extends StatefulWidget {
  final int? id;
  final int? bookingId;

  const HorizontalWeekPicker({super.key, this.id, this.bookingId});

  @override
  _HorizontalWeekPickerState createState() => _HorizontalWeekPickerState();
}

class _HorizontalWeekPickerState extends State<HorizontalWeekPicker> {
  final BookAnAppointmentViewController controller = Get.put(
    BookAnAppointmentViewController(),
  );

  @override
  void initState() {
    super.initState();
    // Start week from Sunday. Once get_available_dates responds the controller
    // moves both the week and the selection to the first bookable date.
    //
    // This widget is mounted from inside an Obx, so the observable must not be
    // written while that build is still running — it would mark the enclosing
    // Obx dirty mid-build and corrupt the element tree.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Don't fight the controller if it already moved to a bookable week.
      if (controller.availableDates.isNotEmpty) return;
      final now = DateTime.now();
      controller.currentWeekStart = now.subtract(
        Duration(days: now.weekday % 7),
      );
    });
  }

  List<DateTime> getWeekDates() {
    return List.generate(
      7,
      (index) => controller.currentWeekStart.add(Duration(days: index)),
    );
  }

  void nextWeek() {
    setState(() {
      controller.currentWeekStart = controller.currentWeekStart.add(
        Duration(days: 7),
      );
    });
  }

  void prevWeek() {
    setState(() {
      controller.currentWeekStart = controller.currentWeekStart.subtract(
        Duration(days: 7),
      );
    });
  }

  bool isCurrentWeek(DateTime date) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday % 7));
    final weekEnd = weekStart.add(Duration(days: 6));

    // Normalize dates to compare only date parts (ignore time)
    final dateOnly = DateTime(date.year, date.month, date.day);
    final weekStartOnly = DateTime(
      weekStart.year,
      weekStart.month,
      weekStart.day,
    );
    final weekEndOnly = DateTime(weekEnd.year, weekEnd.month, weekEnd.day);

    return dateOnly.isAtSameMomentAs(weekStartOnly) ||
        dateOnly.isAtSameMomentAs(weekEndOnly) ||
        (dateOnly.isAfter(weekStartOnly) && dateOnly.isBefore(weekEndOnly));
  }

  // A date is clickable only when the host returned it from get_available_dates
  // (past dates are already excluded by the controller).
  bool isDateClickable(DateTime date) => controller.isDateAvailable(date);

  @override
  Widget build(BuildContext context) {
    return Obx(() => _buildWeek(context));
  }

  Widget _buildWeek(BuildContext context) {
    final weekDates = getWeekDates();
    final isPrevEnabled = controller.currentWeekStart.isAfter(
      DateTime.now().subtract(Duration(days: DateTime.now().weekday % 7)),
    );

    return Column(
      children: [
        // Week navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Text(
                "<",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w100,
                  color:
                      isPrevEnabled
                          ? Colors.black
                          : Colors.grey, // color change
                ),
              ),
              onPressed: isPrevEnabled ? prevWeek : null,
            ),

            /*   Text(
              DateFormat('MMMM yyyy').format(currentWeekStart),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),*/
            CommonText.semiBold(
              DateFormat('MMM yyyy').format(controller.currentWeekStart),
              size: 16,
            ),

            IconButton(
              icon: Text(
                ">",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w100),
              ),
              onPressed: nextWeek,
            ),
          ],
        ),

        SizedBox(height: 10),

        // Weekdays
        // SizedBox(
        //   height: 70,
        //
        //   child: ListView.builder(
        //     scrollDirection: Axis.horizontal,
        //     itemCount: weekDates.length,
        //     physics: NeverScrollableScrollPhysics(),
        //     itemBuilder: (context, index) {
        //       final date = weekDates[index];
        //       final isSelected =
        //           controller.selectedDate.day == date.day &&
        //           controller.selectedDate.month == date.month &&
        //           controller.selectedDate.year == date.year;
        //
        //       final highlightCurrentWeek = isCurrentWeek(date);
        //
        //       return GestureDetector(
        //         onTap: () {
        //           setState(() {
        //             controller.selectedDate = date;
        //             controller.getAvailableSlot(
        //               widget.id ?? 0,
        //               widget.bookingId ?? 0,
        //             );
        //           });
        //         },
        //         child: Container(
        //           width: 50,
        //           height: 70,
        //           margin: EdgeInsets.symmetric(horizontal: 4),
        //           decoration: BoxDecoration(
        //             color:
        //                 isSelected
        //                     ? context.colorScheme.primary
        //                     : highlightCurrentWeek
        //                     ? Colors.white
        //                     : Colors.transparent,
        //             borderRadius: BorderRadius.circular(8),
        //           ),
        //           child: Column(
        //             mainAxisAlignment: MainAxisAlignment.center,
        //             children: [
        //               /* Text(
        //                 DateFormat('E').format(date),
        //                 style: TextStyle(
        //                   color: isSelected
        //                       ? Colors.white
        //                       : highlightCurrentWeek
        //                       ? Colors.grey[900]
        //                       : Colors.grey[700],
        //                 ),
        //               ),*/
        //               CommonText.regular(
        //                 DateFormat('E').format(date),
        //                 size: 14,
        //                 color:
        //                     isSelected
        //                         ? context.colorScheme.surface
        //                         : /*highlightCurrentWeek ? context.colorScheme.primary :*/ context
        //                             .colorScheme
        //                             .onInverseSurface,
        //               ),
        //               SizedBox(height: 4),
        //               CommonText.semiBold(
        //                 date.day.toString(),
        //                 size: 16,
        //                 color:
        //                     isSelected
        //                         ? context.colorScheme.surface
        //                         : /*highlightCurrentWeek ? context.colorScheme.primary :*/ context
        //                             .colorScheme
        //                             .onInverseSurface,
        //               ),
        //             ],
        //           ),
        //         ),
        //       );
        //     },
        //   ),
        // ),
        // Weekdays - Fixed version
        SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children:
                weekDates.map((date) {
                  // final index = weekDates.indexOf(date);
                  // final isSelected = controller.selectedDate.day == date.day &&
                  //     controller.selectedDate.month == date.month &&
                  //     controller.selectedDate.year == date.year;
                  //
                  // final highlightCurrentWeek = isCurrentWeek(date);

                  final isSelected =
                      controller.selectedDate.day == date.day &&
                      controller.selectedDate.month == date.month &&
                      controller.selectedDate.year == date.year;

                  final highlightCurrentWeek = isCurrentWeek(date);
                  final isClickable = isDateClickable(date);
                  return Expanded(
                    child: GestureDetector(
                      // onTap: () {
                      //   setState(() {
                      //     controller.selectedDate = date;
                      //     controller.getAvailableSlot(
                      //       widget.id ?? 0,
                      //       widget.bookingId ?? 0,
                      //     );
                      //   });
                      // },
                      onTap:
                          isClickable
                              ? () {
                                controller.selectedDate = date;
                                debugPrint(
                                  "selectedDate : ${controller.selectedDate}",
                                );
                                controller.clearSelectedSlots();
                                controller.getAvailableSlot(
                                  widget.id ?? 0,
                                  widget.bookingId ?? 0,
                                );
                              }
                              : null,
                      child: Container(
                        height: 70,
                        margin: EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color:
                              isSelected
                                  ? context.colorScheme.primary
                                  : highlightCurrentWeek
                                  ? Colors.white
                                  : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          // border: !isClickable ? Border.all(
                          //   color: Colors.grey.withOpacity(0.3),
                          //   width: 1,
                          // ) : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CommonText.regular(
                              DateFormat('E').format(date),
                              size: 12, // Slightly smaller to fit better
                              maxLines: 1,
                              textAlign: TextAlign.center,
                              color:
                                  !isClickable
                                      ? Colors.black12
                                      : isSelected
                                      ? context.colorScheme.surface
                                      : Colors.black,
                            ),
                            SizedBox(height: 4),
                            CommonText.semiBold(
                              date.day.toString(),
                              size: 16,
                              maxLines: 1,
                              textAlign: TextAlign.center,
                              // color: isSelected
                              //     ? context.colorScheme.surface
                              //     : context.colorScheme.onInverseSurface,
                              color:
                                  !isClickable
                                      ? Colors.black12
                                      : isSelected
                                      ? context.colorScheme.surface
                                      : Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ),
      ],
    );
  }
}
