import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/model/book_an_appointment_view/book_an_appointment_view_model.dart';
import 'package:kissable_userapp/model/book_now/book_now_model.dart' as book_now;
import 'package:kissable_userapp/model/booking_info/booking_info_model.dart';
import 'package:kissable_userapp/model/get_agreement_form_data/get_agreement_form_data_model.dart';
import 'package:kissable_userapp/model/get_available_dates/get_available_dates_model.dart';
import 'package:kissable_userapp/model/get_available_slot/get_available_slot_model.dart';
import 'package:kissable_userapp/repository/agreement_form_repository.dart';
import 'package:kissable_userapp/services/api_service.dart';
import 'package:kissable_userapp/src/features/main/home/agreement_waiver/agreement_review_view.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

/// One pet on the booking form. A booking carries one of these per pet and the
/// server needs exactly one time slot for each.
class PetFormEntry {
  final RxnInt petTypeId = RxnInt();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController breedController = TextEditingController();
  final TextEditingController healthController = TextEditingController();

  Map<String, dynamic> toJson() => {
    "pet_type": petTypeId.value,
    "pet_name": nameController.text.trim(),
    "age": ageController.text.trim(),
    "breed": breedController.text.trim(),
    "health": healthController.text.trim(),
  };

  /// `edit_booking` shape: the pet type key is `type`, and each pet carries the
  /// booking id of its own row plus the slot it is being moved to. [bookingId]
  /// is null for a pet added during the edit — the server creates its row.
  Map<String, dynamic> toEditJson({int? bookingId, int? slotId}) => {
    if (bookingId != null) "booking_id": bookingId,
    "type": petTypeId.value,
    "slot_id": slotId,
    "pet_name": nameController.text.trim(),
    "age": ageController.text.trim(),
    "breed": breedController.text.trim(),
    "health": healthController.text.trim(),
  };

  void dispose() {
    nameController.dispose();
    ageController.dispose();
    breedController.dispose();
    healthController.dispose();
  }
}

class BookAnAppointmentViewController extends GetxController {
  var selectedPet = Rxn<String>();
  var selectedCity = Rxn<String>();

  RxInt selectedPetId = RxInt(0);
  RxInt selectedCityId = RxInt(0);

  /// The pets being booked — always at least one.
  final RxList<PetFormEntry> petEntries = <PetFormEntry>[PetFormEntry()].obs;

  int get petCount => petEntries.length;

  /// Convenience accessors for the first pet, used by the single-pet edit flow.
  TextEditingController get petNameController => petEntries.first.nameController;

  TextEditingController get ageController => petEntries.first.ageController;

  TextEditingController get breedController => petEntries.first.breedController;

  TextEditingController get healthIssuesController =>
      petEntries.first.healthController;

  void addPet() {
    // add() already notifies; an extra refresh() would rebuild twice.
    petEntries.add(PetFormEntry());
  }

  void removePetAt(int index) {
    // The form must always hold at least one pet.
    if (petEntries.length <= 1 || index < 0 || index >= petEntries.length) {
      return;
    }
    // Disposing here would race the rebuild that still has these fields
    // mounted, so retired entries are only freed when the screen closes.
    _retiredEntries.add(petEntries.removeAt(index));
    // One slot per pet — drop the extras that no longer have a pet.
    while (selectedTimeSlots.length > petEntries.length) {
      selectedTimeSlots.removeLast();
    }
    _syncPrimarySlot();
  }

  /// Pets removed from the form, kept alive until [onClose].
  final List<PetFormEntry> _retiredEntries = [];


  /// Kept reactive so the calendar rebuilds when the date/week is changed from
  /// anywhere (including asynchronously, once the available dates arrive).
  final Rx<DateTime> selectedDateRx = DateTime.now().obs;
  final Rx<DateTime> currentWeekStartRx = DateTime.now().obs;

  DateTime get selectedDate => selectedDateRx.value;

  set selectedDate(DateTime value) => selectedDateRx.value = value;

  DateTime get currentWeekStart => currentWeekStartRx.value;

  set currentWeekStart(DateTime value) => currentWeekStartRx.value = value;

  /// Kept for the single-pet edit flow; mirrors the first entry of
  /// [selectedTimeSlots].
  Rx<Afternoon?> selectedTimeSlot = Rx<Afternoon?>(null);

  /// Slots picked for this booking, in tap order. Exactly one per pet.
  final RxList<Afternoon> selectedTimeSlots = <Afternoon>[].obs;

  bool isSlotSelected(Afternoon slot) =>
      selectedTimeSlots.any((s) => s.id == slot.id);

  /// 1-based position of the slot in the selection, or null when unselected —
  /// shown on the chip so the user can see how many are still needed.
  int? slotSelectionIndex(Afternoon slot) {
    final index = selectedTimeSlots.indexWhere((s) => s.id == slot.id);
    return index < 0 ? null : index + 1;
  }

  /// Toggles a slot. Selection is capped at one slot per pet; the user has to
  /// deselect before picking a different time.
  void toggleTimeSlot(Afternoon slot) {
    final index = selectedTimeSlots.indexWhere((s) => s.id == slot.id);
    if (index >= 0) {
      selectedTimeSlots.removeAt(index);
    } else if (isEditMode.value && petCount <= 1) {
      // Editing a single-pet booking still moves it to a single slot.
      selectedTimeSlots
        ..clear()
        ..add(slot);
    } else if (selectedTimeSlots.length < petCount) {
      selectedTimeSlots.add(slot);
    } else {
      Get.snackbar(
        S.current.time_slots,
        S.current.slot_limit_reached(petCount),
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFF45197).withValues(alpha: 0.8),
      );
      return;
    }
    _syncPrimarySlot();
  }

  void clearSelectedSlots() {
    selectedTimeSlots.clear();
    _syncPrimarySlot();
  }

  void _syncPrimarySlot() {
    selectedTimeSlot.value =
        selectedTimeSlots.isEmpty ? null : selectedTimeSlots.first;
  }

  /// Per-pet total incl. tax x pet count.
  double get orderTotal =>
      (getBookingFormDataModel.value.data?.priceTotal ?? 0) * petCount;

  /// Deposit charged up front: per-pet deposit x pet count.
  double get advancePayable =>
      (getBookingFormDataModel.value.data?.hostAdvanceAmount ?? 0) * petCount;

  Rx<GetBookingFormDataModel> getBookingFormDataModel = GetBookingFormDataModel().obs;
  Rx<GetAvailableSlotModel> getAvailableSlotModel = GetAvailableSlotModel().obs;
  Rx<GetBookingInfoModel> getBookingInfoModel = GetBookingInfoModel().obs;

  /// Dates (yyyy-MM-dd) returned by `get_available_dates` for the current host.
  /// Only these dates can be selected in the calendar.
  final RxList<String> availableDates = <String>[].obs;

  var isBookingFormData = false.obs;
  var isAvailableDates = false.obs;
  var isAvailableSlot = false.obs;
  var isBookingInfo = false.obs;
  var isBookNow = false.obs;
  var isEditBookNow = false.obs;

  var pets = <City>[].obs;
  var cities = <City>[].obs;
  TextEditingController tipController = TextEditingController();


  final AgreementFormRepository _agreementFormRepository =
      const AgreementFormRepository();

  /// Saved agreement for the booking being edited, once loaded.
  final Rxn<AgreementFormData> agreementFormData = Rxn<AgreementFormData>();

  var isAgreementFormData = false.obs;

  /// Loads everything the screen needs. In edit mode the saved agreement comes
  /// first: it decides the appointment date and the pet forms, which the
  /// following calls then build their dates and slots around.
  Future<void> loadBookingScreen(
    int? hostId,
    int bookingId, {
    required bool isEdit,
  }) async {
    if (isEdit && bookingId > 0) {
      await getAgreementFormData(bookingId);
    }
    await getBookingFormData(hostId, bookingId);
    await getAvailableDates(hostId, bookingId);
  }

  /// Reloads a saved agreement and rebuilds the form from it.
  Future<void> getAgreementFormData(int? bookingId) async {
    if (bookingId == null || bookingId <= 0) return;

    try {
      isAgreementFormData.value = true;
      final data = await _agreementFormRepository.getAgreementFormData(
        bookingId,
      );
      if (data == null) return;

      agreementFormData.value = data;
      _applyAgreementFormData(data);

      debugPrint(
        "agreement form data: booking ${data.bookingId}, "
        "${data.petCount} pet(s), date ${data.appointmentDate}",
      );
    } finally {
      isAgreementFormData.value = false;
    }
  }

  /// Rebuilds the pet forms and the appointment date from a saved agreement.
  void _applyAgreementFormData(AgreementFormData data) {
    final date = DateTime.tryParse(data.appointmentDate ?? "");
    if (date != null) {
      // Set before get_available_dates runs so it keeps this date selected.
      selectedDate = DateTime(date.year, date.month, date.day);
      currentWeekStart = selectedDate.subtract(
        Duration(days: selectedDate.weekday % 7),
      );
    }

    final pets = [...(data.pets ?? [])]
      ..sort((a, b) => (a.petIndex ?? 0).compareTo(b.petIndex ?? 0));

    if (pets.isEmpty) {
      // Older response: only the first pet, at the top level.
      final entry = petEntries.first;
      entry.nameController.text = data.petName ?? "";
      entry.ageController.text = data.age ?? "";
      entry.breedController.text = data.breed ?? "";
      entry.healthController.text = data.health ?? "";
      return;
    }

    final rebuilt =
        pets.map((pet) {
          final entry = PetFormEntry();
          entry.petTypeId.value = pet.petType;
          entry.nameController.text = pet.petName ?? "";
          entry.ageController.text = pet.age ?? "";
          entry.breedController.text = pet.breed ?? "";
          entry.healthController.text = pet.health ?? "";
          return entry;
        }).toList();

    // The old fields stay alive until the screen closes — see [removePetAt].
    _retiredEntries.addAll(petEntries);
    petEntries.value = rebuilt;

    // The single-pet edit flow books through selectedPetId.
    selectedPetId.value = rebuilt.first.petTypeId.value ?? 0;
  }

  /// Slot ids saved on the agreement, in pet order.
  List<int> get _agreementSlotIds =>
      (agreementFormData.value?.pets ?? [])
          .map((pet) => pet.slotId)
          .whereType<int>()
          .toList();

  /// Re-selects the saved slots once the day's slots have loaded. A saved slot
  /// that the host no longer lists is still shown as selected, so the user sees
  /// what was booked rather than a silently empty selection.
  void _applyAgreementSlots() {
    final ids = _agreementSlotIds;
    if (ids.isEmpty) return;

    final slots = getAvailableSlotModel.value.data?.slots;
    final all = [
      ...(slots?.morning ?? []),
      ...(slots?.afternoon ?? []),
      ...(slots?.evening ?? []),
      ...(slots?.night ?? []),
    ];
    final saved = agreementFormData.value?.pets ?? [];

    final picked = <Afternoon>[];
    for (final id in ids) {
      final match = all.firstWhereOrNull((slot) => slot.id == id);
      picked.add(
        match ??
            Afternoon(
              id: id,
              time: saved.firstWhereOrNull((p) => p.slotId == id)?.slotTime,
              available: true,
              book: true,
            ),
      );
    }

    selectedTimeSlots.value = picked;
    _syncPrimarySlot();
    debugPrint("re-selected saved slots: $ids");
  }

  @override
  void onClose() {
    for (final entry in [...petEntries, ..._retiredEntries]) {
      entry.dispose();
    }
    tipController.dispose();
    super.onClose();
  }

  Future<void> getBookingFormData(int? hostId,int bookingId) async {
    try {
      isBookingFormData.value = true;
      debugPrint("hostId : $hostId");
      final response = await ApiService.post(
        endpoint: 'get_booking_form_data',
        isShow: false,
        useToken: false,
        body: {
          "host_id": hostId.toString(),
          "booking_id" : bookingId.toString(),
        },
      );

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetBookingFormDataModel.fromJson(response);
      getBookingFormDataModel.value = data;
      debugPrint("id : ${getBookingFormDataModel.value.data?.cities ?? ""}");
      if (data.data != null) {
        pets.value = data.data!.pets ?? [];
        cities.value = data.data!.cities ?? [];

        // // Find and set the selected pet
        // final selectedPetData = pets.firstWhereOrNull(
        //   (pet) => pet.selected == true,
        // );
        // selectedPet.value = selectedPetData?.name;
        //
        // final selectedCitiesData = cities.firstWhereOrNull(
        //   (city) => city.selected == true,
        // );
        // selectedCity.value = selectedCitiesData?.name;
        final selectedPetData = pets.firstWhereOrNull(
          (pet) => pet.selected == true,
        );
        if (selectedPetData != null) {
          selectedPet.value = selectedPetData.name; // For display
          // A restored agreement already decided the pet types — don't
          // overwrite them with the host's default selection.
          if (agreementFormData.value == null) {
            selectedPetId.value = selectedPetData.id ?? 0; // For API
            petEntries.first.petTypeId.value = selectedPetData.id;
          }
        }

        // Find and set the selected city (both name and ID)
        final selectedCitiesData = cities.firstWhereOrNull(
          (city) => city.selected == true,
        );
        if (selectedCitiesData != null) {
          selectedCity.value = selectedCitiesData.name; // For display
          selectedCityId.value = selectedCitiesData.id ?? 0; // For API
        }
      }

      debugPrint(
        "Pets: ${pets.map((e) => "${e.name} (${e.selected})").toList()}",
      );
      debugPrint(
        "Cities: ${cities.map((e) => "${e.name} (${e.selected})").toList()}",
      );
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isBookingFormData.value = false;
    }
  }

  static String formatDate(DateTime date) =>
      DateFormat('yyyy-MM-dd').format(date);

  /// A date can be picked only when it is today/in the future AND it was
  /// returned by `get_available_dates`.
  bool isDateAvailable(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);

    if (dateOnly.isBefore(today)) return false;

    return availableDates.contains(formatDate(dateOnly));
  }

  /// Fetches the host's bookable dates. Must be called before any slot lookup —
  /// `get_available_slot` is only requested for one of these dates.
  Future<void> getAvailableDates(int? hostId, int bookingId) async {
    try {
      isAvailableDates.value = true;
      availableDates.clear();

      var body = {"host_id": hostId};
      debugPrint("body : $body");

      final response = await ApiService.post(
        endpoint: 'get_available_dates',
        isShow: false,
        body: body,
      );

      final data = AvailableDatesModel.fromJson(response);

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final dates =
          (data.data?.dates ?? [])
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toSet()
              .where((e) {
                final parsed = DateTime.tryParse(e);
                return parsed != null &&
                    !DateTime(
                      parsed.year,
                      parsed.month,
                      parsed.day,
                    ).isBefore(today);
              })
              .toList()
            ..sort();

      availableDates.value = dates;
      debugPrint("availableDates : $availableDates");

      _selectFirstAvailableDate(hostId, bookingId);
    } catch (e) {
      debugPrint('Error fetching available dates: $e');
      availableDates.clear();
      getAvailableSlotModel.value = GetAvailableSlotModel();
    } finally {
      isAvailableDates.value = false;
    }
  }

  /// Moves the calendar to the first bookable date and loads its slots.
  void _selectFirstAvailableDate(int? hostId, int bookingId) {
    if (availableDates.isEmpty) {
      clearSelectedSlots();
      getAvailableSlotModel.value = GetAvailableSlotModel();
      return;
    }

    // Keep the current selection when it is still bookable (e.g. edit mode).
    final firstDate =
        isDateAvailable(selectedDate)
            ? selectedDate
            : DateTime.parse(availableDates.first);

    selectedDate = firstDate;
    currentWeekStart = firstDate.subtract(Duration(days: firstDate.weekday % 7));

    getAvailableSlot(hostId, bookingId);
  }

  RxBool isEditMode = false.obs;
  Rx<Afternoon?> originalBookedSlot = Rx<Afternoon?>(null);
  Future<void> getAvailableSlot1(int? hostId,int bookingId) async {
    try {
      isAvailableSlot.value = true;

      String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
      debugPrint("formatted date: $formattedDate");
      debugPrint("hostId : $hostId");
      var body = {
        "host_id": hostId.toString(),
        "date": formattedDate,
        "booking_id": bookingId.toString()
        //
        // "host_id":8.toString(),
        // "date": "2025-09-04",
        // "booking_id" : 1.toString()
      };
      debugPrint("body : $body");
      // debugPrint("bookingId : $bookingId");
      final response = await ApiService.post(
        endpoint: 'get_available_slot',
        isShow: false,
        useToken: false,
        body: body,
      );

      final data = GetAvailableSlotModel.fromJson(response);
      getAvailableSlotModel.value = data;

      // If in edit mode and booking ID is provided, find and pre-select the booked slot
      if (bookingId > 0) {
        isEditMode.value = true;
        _findAndSelectBookedSlot();
      }
      debugPrint(
        "morning slots: ${getAvailableSlotModel.value.data?.slots?.morning?.length}",
      );
      debugPrint(
        "afternoon slots: ${getAvailableSlotModel.value.data?.slots?.afternoon?.length}",
      );
      debugPrint(
        "evening slots: ${getAvailableSlotModel.value.data?.slots?.evening?.length}",
      );
      debugPrint(
        "night slots: ${getAvailableSlotModel.value.data?.slots?.night?.length}",
      );
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isAvailableSlot.value = false;
    }
  }

  Future<void> getAvailableSlot(int? hostId, int bookingId) async {
    // Never request slots for a date the host is not available on.
    if (!isDateAvailable(selectedDate)) {
      debugPrint("skipped get_available_slot: ${formatDate(selectedDate)} is not an available date");
      clearSelectedSlots();
      getAvailableSlotModel.value = GetAvailableSlotModel();
      return;
    }

    try {
      isAvailableSlot.value = true;

      String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
      debugPrint("formatted date: $formattedDate");
      debugPrint("hostId : $hostId");

      var body = {
        "host_id": hostId.toString(),
        "date": formattedDate,
        "booking_id": bookingId.toString()
      };

      debugPrint("body : $body");

      final response = await ApiService.post(
        endpoint: 'get_available_slot',
        isShow: false,
        useToken: false,
        body: body,
      );

      final data = GetAvailableSlotModel.fromJson(response);
      getAvailableSlotModel.value = data;

      // Slot ids belong to a single date — drop the old picks when the date changes.
      if (selectedTimeSlots.isNotEmpty && !isEditMode.value) {
        clearSelectedSlots();
      }

      // If in edit mode and booking ID is provided, find and pre-select the booked slot
      if (bookingId > 0) {
        isEditMode.value = true;
        if (_agreementSlotIds.isEmpty) {
          _findAndSelectBookedSlot();
        } else {
          // The saved agreement knows every pet's slot, not just one.
          _applyAgreementSlots();
        }
      }

      // Debug logging
      final slots = data.data?.slots;
      if (slots != null) {
        debugPrint("morning slots: ${slots.morning?.length ?? 0}");
        debugPrint("afternoon slots: ${slots.afternoon?.length ?? 0}");
        debugPrint("evening slots: ${slots.evening?.length ?? 0}");
        debugPrint("night slots: ${slots.night?.length ?? 0}");
      } else {
        debugPrint("No slots data received");
      }

    } catch (e) {
      debugPrint('Error fetching available slots: $e');
      // Reset the model to ensure UI shows "no slots available"
      getAvailableSlotModel.value = GetAvailableSlotModel();
    } finally {
      isAvailableSlot.value = false;
    }
  }

  void _findAndSelectBookedSlot() {
    final slots = getAvailableSlotModel.value.data?.slots;
    if (slots == null) return;

    // Check all time periods for booked slots
    final allSlots = [
      ...(slots.morning ?? []),
      ...(slots.afternoon ?? []),
      ...(slots.evening ?? []),
      ...(slots.night ?? []),
    ];

    // Find the booked slot
    final bookedSlot = allSlots.firstWhereOrNull((slot) => slot.book == true);

    if (bookedSlot != null) {
      originalBookedSlot.value = bookedSlot;
      selectedTimeSlots
        ..clear()
        ..add(bookedSlot); // Pre-select it
      _syncPrimarySlot();
      debugPrint("Pre-selected booked slot: ${bookedSlot.id} - ${bookedSlot.time}");
    }
  }

  List<Afternoon> getAvailableSlotsByPeriod(String period) {
    final slots = getAvailableSlotModel.value.data?.slots;
    if (slots == null) return [];

    List<Afternoon>? periodSlots;
    switch (period.toLowerCase()) {
      case 'morning':
        periodSlots = slots.morning;
        break;
      case 'afternoon':
        periodSlots = slots.afternoon;
        break;
      case 'evening':
        periodSlots = slots.evening;
        break;
      case 'night':
        periodSlots = slots.night;
        break;
    }

    // Return all slots (both available and unavailable)
    return periodSlots ?? [];
  }

  /// Result of the last successful `book_now`, kept so the payment/agreement
  /// step can show the deposit and the pet → slot mapping the server decided.
  Rxn<book_now.Data> bookNowResult = Rxn<book_now.Data>();

  /// Returns null when the form is complete, otherwise the message to show.
  String? validateBookingForm() {
    for (var i = 0; i < petEntries.length; i++) {
      final entry = petEntries[i];
      if ((entry.petTypeId.value ?? 0) == 0) {
        return S.current.select_pet_type_for_pet(i + 1);
      }
    }
    if (selectedCityId.value == 0) {
      return S.current.please_select_city;
    }
    if (!isDateAvailable(selectedDate)) {
      return S.current.select_available_date;
    }
    if (selectedTimeSlots.length != petCount) {
      return S.current.select_exact_slots(petCount);
    }
    return null;
  }

  Future<void> bookNow(
    int? hostId,
    String name,
    String address,
      dynamic distance,
    double rating,
    String imageUrl,
  ) async {
    final error = validateBookingForm();
    if (error != null) {
      Get.snackbar(
        S.current.booking,
        error,
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFF45197).withValues(alpha: 0.8),
      );
      return;
    }

    isBookNow.value = true;

    String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
    debugPrint("formatted date: $formattedDate");

    // price/tax/total stay PER PET — the server multiplies by the pet count.
    var body = {
      "host_id": hostId,
      "date": formattedDate,
      "price": getBookingFormDataModel.value.data?.price,
      "tax_percentage": getBookingFormDataModel.value.data?.taxPercentage,
      "total_price": getBookingFormDataModel.value.data?.priceTotal,
      "city": selectedCityId.value,
      "pets": petEntries.map((e) => e.toJson()).toList(),
      "slot_ids": selectedTimeSlots.map((s) => s.id).toList(),
    };
    debugPrint("body : $body");
    try {
      final response = await ApiService.post(
        endpoint: 'book_now',
        body: body,
        isShow: true,
      );

      debugPrint("message: ${response['message']}");
      if (response['status'] == true) {
        final data = book_now.BookNowModel.fromJson(response).data;
        bookNowResult.value = data;

        debugPrint("bookingId : ${data?.bookingId}");
        debugPrint("advance payable : ${data?.advancePayable}");
        for (final pet in data?.pets ?? <book_now.BookedPet>[]) {
          debugPrint("pet ${pet.petName} -> slot ${pet.slotId} (${pet.slotTime})");
        }

        Get.to(
          () => AgreementReviewView(
            id: hostId ?? 0,
            name: name,
            address: address,
            distance: distance,
            rating: rating,
            imageUrl: imageUrl,
            // Primary booking id of the group — every follow-up call uses it.
            bookingId: data?.bookingId,
            totalHostAdvanceAmount: data?.advancePayable??0.0,
          ),
        );
      }
    } catch (e) {
      debugPrint("Error in bookNow: $e");
    } finally {
      isBookNow.value = false; // Stop loading in all cases
    }
  }


  /// Pets of the booking currently loaded in [getBookingInfoModel], ordered by
  /// `pet_index`. Falls back to the mapping returned by the last `book_now`
  /// when the booking_info response predates multi-pet, and is empty for a
  /// legacy single-pet booking (whose pet is in the top-level fields).
  List<BookingInfoPet> get bookingInfoPets {
    final pets = getBookingInfoModel.value.data?.pets ?? [];
    if (pets.isNotEmpty) {
      final ordered = [...pets]..sort(
        (a, b) => (a.petIndex ?? 0).compareTo(b.petIndex ?? 0),
      );
      return ordered;
    }

    final booked = bookNowResult.value?.pets ?? [];
    if (booked.isEmpty) return [];

    final ordered = [...booked]..sort(
      (a, b) => (a.petIndex ?? 0).compareTo(b.petIndex ?? 0),
    );
    return ordered
        .map(
          (pet) => BookingInfoPet(
            bookingId: pet.bookingId,
            petIndex: pet.petIndex,
            petName: pet.petName,
            slotId: pet.slotId,
            slotTime: pet.slotTime,
          ),
        )
        .toList();
  }

  Future<void> getBookingInfo(int? bookingId) async {
    try {
      isBookingInfo.value = true;

      // debugPrint("bookingId : $bookingId");
      final response = await ApiService.post(
        endpoint: 'booking_info',
        isShow: false,
        body: {
          "booking_id": bookingId.toString(),
        },
      );

      final data = GetBookingInfoModel.fromJson(response);
      getBookingInfoModel.value = data;

      debugPrint(
        "morning slots: ${getBookingInfoModel.value.data?.hostName}",
      );
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isBookingInfo.value = false;
    }
  }



  Future<void> editBooking(int? hostId, int? bookingId) async {
    final error = validateBookingForm();
    if (error != null) {
      Get.snackbar(
        S.current.booking,
        error,
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFF45197).withValues(alpha: 0.8),
      );
      return;
    }

    isEditBookNow.value = true;

    String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
    debugPrint("formatted date: $formattedDate");

    // Each pet keeps the booking id of its own row. Rows come from the saved
    // agreement in the same order the form was rebuilt in, so index i of the
    // form is index i of the agreement; pets added during the edit have none.
    final savedPets = [...(agreementFormData.value?.pets ?? [])]
      ..sort((a, b) => (a.petIndex ?? 0).compareTo(b.petIndex ?? 0));

    var body = {
      "booking_id": bookingId,
      "host_id": hostId,
      "city": selectedCityId.value,
      "appointment_date": formattedDate,
      "pets": [
        for (var i = 0; i < petEntries.length; i++)
          petEntries[i].toEditJson(
            // Without a saved agreement there is only the one row, whose id is
            // the booking id itself.
            bookingId:
                i < savedPets.length
                    ? savedPets[i].bookingId
                    : (i == 0 && savedPets.isEmpty ? bookingId : null),
            slotId:
                i < selectedTimeSlots.length ? selectedTimeSlots[i].id : null,
          ),
      ],
    };

    debugPrint("body : $body");

    try {
      final response = await ApiService.post(
        isShow: true,
        endpoint: 'edit_booking',
        body: body,
      );

      debugPrint("message: ${response['message']}");
      if (response['status'] == true) {
        debugPrint("bookingId : ${response['data']?["booking_id"]}");

        Get.offAll(() => MainView(option: BottomNavigationOption.myBookings));
      }
    } catch (e) {
      debugPrint("Error in editBooking: $e");
    } finally {
      isEditBookNow.value = false;
    }
  }
}
