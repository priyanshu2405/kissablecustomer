import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class ApiMessageStringFile {

  static String getApiErrorMessage(String message) {
    final Map<String, String> errorMap = {
      "The host id field is required.": S.current.host_id_required,
      "The price field is required.": S.current.price_required,
      "The tax percentage field is required.": S.current.tax_percentage_required,
      "The total price field is required.": S.current.total_price_required,
      "The pet type field is required.": S.current.pet_type_required,
      "The selected pet type is invalid.": S.current.invalid_pet_type,
      "The city field is required.": S.current.city_required,
      "The selected city is invalid.": S.current.invalid_city,
      "The date field is required.": S.current.date_required,
      "The slot id field is required.": S.current.slot_id_required,
      "The selected slot id is invalid.": S.current.invalid_slot_id,
      "Same date and time slot can't book": S.current.same_date_slot_booked,
      "Same date and time slot can't book.": S.current.same_date_slot_booked,
      "Booked successfully.": S.current.booking_success,

      // store_agreement api
      "The booking id field is required.": S.current.booking_id_required,
      "The booking id must be an integer.": S.current.booking_id_integer,
      "The selected booking id is invalid.": S.current.invalid_booking_id,
      "The your name field is required.": S.current.your_name_required,
      "The your name must be a string.": S.current.your_name_string,
      "The your name may not be greater than 255 characters.": S.current.your_name_max_length,
      "The residence must be a string.": S.current.residence_string,
      "The residence may not be greater than 255 characters.": S.current.residence_max_length,
      "The phone field is required.": S.current.phone_required,
      "The phone must be a string.": S.current.phone_string,
      "The phone may not be greater than 20 characters.": S.current.phone_max_length,
      "The pet name must be a string.": S.current.pet_name_string,
      "The pet name may not be greater than 255 characters.": S.current.pet_name_max_length,
      "The age must be an integer.": S.current.age_integer,
      "The breed must be a string.": S.current.breed_string,
      "The breed may not be greater than 255 characters.": S.current.breed_max_length,
      "The health must be a string.": S.current.health_string,
      "The email field is required.": S.current.email_required,
      "The email must be a valid email address.": S.current.email_invalid,
      "The agree field is required.": S.current.agree_required,
      "The agree field must be true or false.": S.current.agree_boolean,
      "The signature field is required.": S.current.signature_required,
      "Agreement stored successfully": S.current.agreement_stored_successfully,

      "The host id must be an integer.": S.current.host_id_integer,
      "The selected host id is invalid.": S.current.invalid_host_id,
      "The amount field is required.": S.current.amount_required,
      "The amount must be a number.": S.current.amount_number,
      "The amount must be at least 1.": S.current.amount_minimum,
      "The payment method field is required.": S.current.payment_method_required,
      "The payment method must be a string.": S.current.payment_method_string,
      "The payment method may not be greater than 50 characters.": S.current.payment_method_max_length,
      "The transaction id field is required.": S.current.transaction_id_required,
      "The transaction id must be a string.": S.current.transaction_id_string,
      "Booking not found": S.current.booking_not_found,
      "Booking already fully paid": S.current.booking_already_fully_paid,
      "Payment successfully processed": S.current.payment_successfully_processed,

      "Sorry, we couldn’t find that user.": S.current.user_not_found,
      "The name field is required.": S.current.name_required,
      "The email has already been taken.": S.current.email_already_taken,
      "The phone no field is required.": S.current.phone_no_required,
      "Profile Updated Successfully": S.current.profile_updated_successfully,
      "Profile update failed": S.current.profile_update_failed,

      "The type field is required.": S.current.type_required,
      "The type must be an integer.": S.current.type_integer,
      "The selected type is invalid.": S.current.invalid_type,
      "The city must be an integer.": S.current.city_integer,
      "The appointment date field is required.": S.current.appointment_date_required,
      "The slot id must be an integer.": S.current.slot_id_integer,
      "Editing not allowed: Technician has already been assigned to this booking.": S.current.editing_not_allowed_technician_assigned,
      "Booking updated successfully": S.current.booking_updated_successfully,

      "The phone field must be between 8 and 13 characters.": S.current.phone_between_8_13,
      "The message field is required.": S.current.message_required,
      "Thank you, your message has been received and we will get in touch with you.": S.current.contact_message_success,

      "The old password field is required.": S.current.old_password_required,
      "The old password must be a string.": S.current.old_password_string,
      "The password field is required.": S.current.password_required,
      "The confirm password field is required.": S.current.confirm_password_required_message,
      "The confirm password and password must match.": S.current.confirm_password_mismatch,
      "Old password is incorrect": S.current.old_password_incorrect,
      "Password changed successfully": S.current.password_changed_successfully,

      "Email is required": S.current.email_required_simple,
      "Please check your email for your login details": S.current.check_email_login_details,

      "Logout Successfully": S.current.logout_successfully,
      "Failed to send OTP email.": S.current.failed_send_otp_email,
      "User OTP not verified. Please verify OTP first": S.current.user_otp_not_verified,
      "Incorrect password": S.current.incorrect_password,
      "Login Successful": S.current.login_successful,
      "The user id field is required.": S.current.user_id_required,
      "The selected user id is invalid.": S.current.invalid_user_id,
      "OTP resent successfully": S.current.otp_resent_successfully,
      "The otp field is required.": S.current.otp_required,
      "Incorrect OTP": S.current.incorrect_otp,
      "Registered Successfully": S.current.registered_successfully,
    };

   /* // final normalized = message.trim().replaceAll('\n', '');
    final normalized = message
        .trim()
        .replaceAll('\n', '')
        .replaceAll('\r', '');

    if (normalized.contains(',')) {
      return normalized
          .split(',')
          .map((e) => errorMap[e.trim()] ?? e.trim())
          .join('\n');
    }

    return errorMap[normalized] ?? normalized;*/


    final normalized = message
        .trim()
        .replaceAll('\n', '')
        .replaceAll('\r', '');

    if (errorMap.containsKey(normalized)) {
      return errorMap[normalized]!;
    }

    if (normalized.contains(',')) {
      return normalized
          .split(',')
          .map((e) => errorMap[e.trim()] ?? e.trim())
          .join('\n');
    }

    return errorMap[normalized] ?? normalized;
  }
}