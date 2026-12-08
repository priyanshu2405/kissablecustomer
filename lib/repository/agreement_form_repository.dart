import 'package:flutter/material.dart';
import 'package:kissable_userapp/model/get_agreement_form_data/get_agreement_form_data_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

/// Network access for the saved agreement/booking form.
class AgreementFormRepository {
  const AgreementFormRepository();

  /// Reloads a saved agreement. Any pet's `booking_id` returns the whole order,
  /// so the caller can pass the primary id or any of the per-pet ids.
  ///
  /// Returns null when the request fails or the API reports an error.
  Future<AgreementFormData?> getAgreementFormData(int bookingId) async {
    try {
      final response = await ApiService.post(
        endpoint: 'get_agreement_form_data',
        isShow: false,
        body: {"booking_id": bookingId},
      );

      final model = GetAgreementFormDataModel.fromJson(response);
      if (model.status != true) {
        debugPrint("get_agreement_form_data failed: ${model.message}");
        return null;
      }
      return model.data;
    } catch (e) {
      debugPrint("Error fetching agreement form data: $e");
      return null;
    }
  }
}
