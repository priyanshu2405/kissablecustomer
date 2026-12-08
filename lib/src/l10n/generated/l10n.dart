// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Kissable`
  String get appName {
    return Intl.message('Kissable', name: 'appName', desc: '', args: []);
  }

  /// `Sign In`
  String get signIn {
    return Intl.message('Sign In', name: 'signIn', desc: '', args: []);
  }

  /// `Forgot your password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot your password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Create an account`
  String get signUp {
    return Intl.message(
      'Create an account',
      name: 'signUp',
      desc: '',
      args: [],
    );
  }

  /// `OTP Verification`
  String get otpVerify {
    return Intl.message(
      'OTP Verification',
      name: 'otpVerify',
      desc: '',
      args: [],
    );
  }

  /// `verify`
  String get verify {
    return Intl.message('verify', name: 'verify', desc: '', args: []);
  }

  /// `Select Language`
  String get selectLanguage {
    return Intl.message(
      'Select Language',
      name: 'selectLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Don’t have an account? `
  String get dont_have_account {
    return Intl.message(
      'Don’t have an account? ',
      name: 'dont_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get sign_up {
    return Intl.message('Sign Up', name: 'sign_up', desc: '', args: []);
  }

  /// `Remember Password? `
  String get remember_password {
    return Intl.message(
      'Remember Password? ',
      name: 'remember_password',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Don't worry! It occurs. Please enter the email address linked with your account.`
  String get forgot_password_message {
    return Intl.message(
      'Don\'t worry! It occurs. Please enter the email address linked with your account.',
      name: 'forgot_password_message',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get enter_email {
    return Intl.message(
      'Enter your email',
      name: 'enter_email',
      desc: '',
      args: [],
    );
  }

  /// `Send code`
  String get send_code {
    return Intl.message('Send code', name: 'send_code', desc: '', args: []);
  }

  /// `Reset Password`
  String get reset_password {
    return Intl.message(
      'Reset Password',
      name: 'reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Create new password`
  String get create_new_password {
    return Intl.message(
      'Create new password',
      name: 'create_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Your new password must be unique from those previously used.`
  String get password_unique_message {
    return Intl.message(
      'Your new password must be unique from those previously used.',
      name: 'password_unique_message',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_password {
    return Intl.message(
      'New Password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get first_name {
    return Intl.message('First Name', name: 'first_name', desc: '', args: []);
  }

  /// `Last Name`
  String get last_name {
    return Intl.message('Last Name', name: 'last_name', desc: '', args: []);
  }

  /// `Phone Number`
  String get phone_number {
    return Intl.message(
      'Phone Number',
      name: 'phone_number',
      desc: '',
      args: [],
    );
  }

  /// `You accept our `
  String get accept_terms {
    return Intl.message(
      'You accept our ',
      name: 'accept_terms',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions and Privacy Policy`
  String get terms_privacy {
    return Intl.message(
      'Terms and Conditions and Privacy Policy',
      name: 'terms_privacy',
      desc: '',
      args: [],
    );
  }

  /// `I agree to receive email and marketing messages from KissableK9`
  String get agree_marketing {
    return Intl.message(
      'I agree to receive email and marketing messages from KissableK9',
      name: 'agree_marketing',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get log_in {
    return Intl.message('Log In', name: 'log_in', desc: '', args: []);
  }

  /// `Already have account? `
  String get already_have_account {
    return Intl.message(
      'Already have account? ',
      name: 'already_have_account',
      desc: '',
      args: [],
    );
  }

  /// `An OTP has been sent to your registered email id {phone}`
  String otp_sent(Object phone) {
    return Intl.message(
      'An OTP has been sent to your registered email id $phone',
      name: 'otp_sent',
      desc: '',
      args: [phone],
    );
  }

  /// `Didn't receive the code? `
  String get didnt_receive_code {
    return Intl.message(
      'Didn\'t receive the code? ',
      name: 'didnt_receive_code',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get resend_code {
    return Intl.message('Resend code', name: 'resend_code', desc: '', args: []);
  }

  /// `Enter OTP Here`
  String get enter_otp_here {
    return Intl.message(
      'Enter OTP Here',
      name: 'enter_otp_here',
      desc: '',
      args: [],
    );
  }

  /// `Select Your location`
  String get select_your_location {
    return Intl.message(
      'Select Your location',
      name: 'select_your_location',
      desc: '',
      args: [],
    );
  }

  /// `Confirm and save`
  String get confirm_and_save {
    return Intl.message(
      'Confirm and save',
      name: 'confirm_and_save',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `My Bookings`
  String get my_bookings {
    return Intl.message('My Bookings', name: 'my_bookings', desc: '', args: []);
  }

  /// `K9 News`
  String get k9_news {
    return Intl.message('K9 News', name: 'k9_news', desc: '', args: []);
  }

  /// `My Profile`
  String get my_profile {
    return Intl.message('My Profile', name: 'my_profile', desc: '', args: []);
  }

  /// `Map View`
  String get map_view {
    return Intl.message('Map View', name: 'map_view', desc: '', args: []);
  }

  /// `List View`
  String get list_view {
    return Intl.message('List View', name: 'list_view', desc: '', args: []);
  }

  /// `Order No`
  String get order_no {
    return Intl.message('Order No', name: 'order_no', desc: '', args: []);
  }

  /// `Paid Amount`
  String get paid_amount {
    return Intl.message('Paid Amount', name: 'paid_amount', desc: '', args: []);
  }

  /// `Date & Time`
  String get date_time {
    return Intl.message('Date & Time', name: 'date_time', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `VIEW DETAILS`
  String get view_details {
    return Intl.message(
      'VIEW DETAILS',
      name: 'view_details',
      desc: '',
      args: [],
    );
  }

  /// `Give Rating`
  String get give_rating {
    return Intl.message('Give Rating', name: 'give_rating', desc: '', args: []);
  }

  /// `CANCEL ORDER`
  String get cancel_order {
    return Intl.message(
      'CANCEL ORDER',
      name: 'cancel_order',
      desc: '',
      args: [],
    );
  }

  /// `News`
  String get news {
    return Intl.message('News', name: 'news', desc: '', args: []);
  }

  /// `Review`
  String get review {
    return Intl.message('Review', name: 'review', desc: '', args: []);
  }

  /// `Pay Now`
  String get pay_now {
    return Intl.message('Pay Now', name: 'pay_now', desc: '', args: []);
  }

  /// `Service at`
  String get service_at {
    return Intl.message('Service at', name: 'service_at', desc: '', args: []);
  }

  /// `Pet type`
  String get pet_type {
    return Intl.message('Pet type', name: 'pet_type', desc: '', args: []);
  }

  /// `Preferred city`
  String get preferred_city {
    return Intl.message(
      'Preferred city',
      name: 'preferred_city',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled date and time`
  String get scheduled_date_time {
    return Intl.message(
      'Scheduled date and time',
      name: 'scheduled_date_time',
      desc: '',
      args: [],
    );
  }

  /// `View Details`
  String get view_details_1 {
    return Intl.message(
      'View Details',
      name: 'view_details_1',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Order`
  String get cancel_order_1 {
    return Intl.message(
      'Cancel Order',
      name: 'cancel_order_1',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get contact_us {
    return Intl.message('Contact Us', name: 'contact_us', desc: '', args: []);
  }

  /// `About Us`
  String get about_us {
    return Intl.message('About Us', name: 'about_us', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Setting`
  String get setting {
    return Intl.message('Setting', name: 'setting', desc: '', args: []);
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Agreement to waiver`
  String get agreement_to_waiver {
    return Intl.message(
      'Agreement to waiver',
      name: 'agreement_to_waiver',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `I agree`
  String get i_agree {
    return Intl.message('I agree', name: 'i_agree', desc: '', args: []);
  }

  /// `Enter Your Name`
  String get enter_your_name {
    return Intl.message(
      'Enter Your Name',
      name: 'enter_your_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter City/Town of Your Residence`
  String get enter_city_town {
    return Intl.message(
      'Enter City/Town of Your Residence',
      name: 'enter_city_town',
      desc: '',
      args: [],
    );
  }

  /// `Your Name`
  String get your_name {
    return Intl.message('Your Name', name: 'your_name', desc: '', args: []);
  }

  /// `City/Town of Your Residence`
  String get city_town {
    return Intl.message(
      'City/Town of Your Residence',
      name: 'city_town',
      desc: '',
      args: [],
    );
  }

  /// `Enter Phone Number`
  String get enter_phone_number {
    return Intl.message(
      'Enter Phone Number',
      name: 'enter_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Enter Pet Name`
  String get enter_pet_name {
    return Intl.message(
      'Enter Pet Name',
      name: 'enter_pet_name',
      desc: '',
      args: [],
    );
  }

  /// `Pet Name`
  String get pet_name {
    return Intl.message('Pet Name', name: 'pet_name', desc: '', args: []);
  }

  /// `Enter Age`
  String get enter_age {
    return Intl.message('Enter Age', name: 'enter_age', desc: '', args: []);
  }

  /// `Age`
  String get age {
    return Intl.message('Age', name: 'age', desc: '', args: []);
  }

  /// `Enter Breed`
  String get enter_breed {
    return Intl.message('Enter Breed', name: 'enter_breed', desc: '', args: []);
  }

  /// `Breed`
  String get breed {
    return Intl.message('Breed', name: 'breed', desc: '', args: []);
  }

  /// `Enter here`
  String get enter_here {
    return Intl.message('Enter here', name: 'enter_here', desc: '', args: []);
  }

  /// `Any Health Issues that your dog has that has been treated or diagnosed?`
  String get any_health_issues {
    return Intl.message(
      'Any Health Issues that your dog has that has been treated or diagnosed?',
      name: 'any_health_issues',
      desc: '',
      args: [],
    );
  }

  /// `Enter email`
  String get enter_email_tile {
    return Intl.message(
      'Enter email',
      name: 'enter_email_tile',
      desc: '',
      args: [],
    );
  }

  /// `E-mail`
  String get email_label {
    return Intl.message('E-mail', name: 'email_label', desc: '', args: []);
  }

  /// `I have read and understand the above information`
  String get read_understand_info {
    return Intl.message(
      'I have read and understand the above information',
      name: 'read_understand_info',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Sign Digital Signature`
  String get sign_digital_signature {
    return Intl.message(
      'Sign Digital Signature',
      name: 'sign_digital_signature',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Apply`
  String get apply {
    return Intl.message('Apply', name: 'apply', desc: '', args: []);
  }

  /// `Successful`
  String get successful {
    return Intl.message('Successful', name: 'successful', desc: '', args: []);
  }

  /// `Subscription ID`
  String get subscription_id {
    return Intl.message(
      'Subscription ID',
      name: 'subscription_id',
      desc: '',
      args: [],
    );
  }

  /// `Payment Completed Successfully`
  String get payment_completed_successfully {
    return Intl.message(
      'Payment Completed Successfully',
      name: 'payment_completed_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Go To My Bookings`
  String get go_to_my_bookings {
    return Intl.message(
      'Go To My Bookings',
      name: 'go_to_my_bookings',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Your Address`
  String get your_address {
    return Intl.message(
      'Your Address',
      name: 'your_address',
      desc: '',
      args: [],
    );
  }

  /// `Uploaded images`
  String get uploaded_images {
    return Intl.message(
      'Uploaded images',
      name: 'uploaded_images',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Give your rating`
  String get give_your_rating {
    return Intl.message(
      'Give your rating',
      name: 'give_your_rating',
      desc: '',
      args: [],
    );
  }

  /// `Add Your Feedback`
  String get add_your_feedback {
    return Intl.message(
      'Add Your Feedback',
      name: 'add_your_feedback',
      desc: '',
      args: [],
    );
  }

  /// `Add text here`
  String get add_text_here {
    return Intl.message(
      'Add text here',
      name: 'add_text_here',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Edit Profile`
  String get edit_profile {
    return Intl.message(
      'Edit Profile',
      name: 'edit_profile',
      desc: '',
      args: [],
    );
  }

  /// `Enter Full Name`
  String get enter_full_name {
    return Intl.message(
      'Enter Full Name',
      name: 'enter_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter Mobile`
  String get enter_mobile {
    return Intl.message(
      'Enter Mobile',
      name: 'enter_mobile',
      desc: '',
      args: [],
    );
  }

  /// `Mobile`
  String get mobile {
    return Intl.message('Mobile', name: 'mobile', desc: '', args: []);
  }

  /// `Enter Message`
  String get enter_message {
    return Intl.message(
      'Enter Message',
      name: 'enter_message',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get message {
    return Intl.message('Message', name: 'message', desc: '', args: []);
  }

  /// `Full Name`
  String get full_name {
    return Intl.message('Full Name', name: 'full_name', desc: '', args: []);
  }

  /// `Notification`
  String get notification {
    return Intl.message(
      'Notification',
      name: 'notification',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get change_password {
    return Intl.message(
      'Change Password',
      name: 'change_password',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get terms_conditions {
    return Intl.message(
      'Terms & Conditions',
      name: 'terms_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Update Password`
  String get update_password {
    return Intl.message(
      'Update Password',
      name: 'update_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter Current Password`
  String get enter_current_password {
    return Intl.message(
      'Enter Current Password',
      name: 'enter_current_password',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get current_password {
    return Intl.message(
      'Current Password',
      name: 'current_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter New Password`
  String get enter_new_password {
    return Intl.message(
      'Enter New Password',
      name: 'enter_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter Re-type New Password`
  String get enter_retype_new_password {
    return Intl.message(
      'Enter Re-type New Password',
      name: 'enter_retype_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Re-type New Password`
  String get retype_new_password {
    return Intl.message(
      'Re-type New Password',
      name: 'retype_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get please_enter_your_email {
    return Intl.message(
      'Please enter your email',
      name: 'please_enter_your_email',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email address.`
  String get please_enter_valid_email {
    return Intl.message(
      'Please enter a valid email address.',
      name: 'please_enter_valid_email',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Please enter correct email`
  String get please_enter_correct_email {
    return Intl.message(
      'Please enter correct email',
      name: 'please_enter_correct_email',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter First Name`
  String get enter_first_name {
    return Intl.message(
      'Please Enter First Name',
      name: 'enter_first_name',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter Last Name`
  String get enter_last_name {
    return Intl.message(
      'Please Enter Last Name',
      name: 'enter_last_name',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter Phone Number`
  String get enter_phone_number_1 {
    return Intl.message(
      'Please Enter Phone Number',
      name: 'enter_phone_number_1',
      desc: '',
      args: [],
    );
  }

  /// `Confirm password is required`
  String get confirm_password_required {
    return Intl.message(
      'Confirm password is required',
      name: 'confirm_password_required',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_do_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_do_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Password requirements:\n• At least 8 characters\n• One uppercase letter\n• One lowercase letter\n• One number\n• One special character`
  String get error_password_title {
    return Intl.message(
      'Password requirements:\n• At least 8 characters\n• One uppercase letter\n• One lowercase letter\n• One number\n• One special character',
      name: 'error_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions`
  String get terms_and_conditions {
    return Intl.message(
      'Terms and Conditions',
      name: 'terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// ` and `
  String get and {
    return Intl.message(' and ', name: 'and', desc: '', args: []);
  }

  /// `Please enter OTP`
  String get please_enter_otp {
    return Intl.message(
      'Please enter OTP',
      name: 'please_enter_otp',
      desc: '',
      args: [],
    );
  }

  /// `Failed to logout. Please try again.`
  String get logoutFailed {
    return Intl.message(
      'Failed to logout. Please try again.',
      name: 'logoutFailed',
      desc: '',
      args: [],
    );
  }

  /// `Logout failed. Please check your connection and try again.`
  String get logoutFailedConnection {
    return Intl.message(
      'Logout failed. Please check your connection and try again.',
      name: 'logoutFailedConnection',
      desc: '',
      args: [],
    );
  }

  /// `Please enter password`
  String get please_enter_password {
    return Intl.message(
      'Please enter password',
      name: 'please_enter_password',
      desc: '',
      args: [],
    );
  }

  /// `Min 8 characters required for password.`
  String get min_8_chars_required {
    return Intl.message(
      'Min 8 characters required for password.',
      name: 'min_8_chars_required',
      desc: '',
      args: [],
    );
  }

  /// `At least 1 uppercase letter needed.`
  String get at_least_1_uppercase {
    return Intl.message(
      'At least 1 uppercase letter needed.',
      name: 'at_least_1_uppercase',
      desc: '',
      args: [],
    );
  }

  /// `At least 1 special character needed.`
  String get at_least_1_special_char {
    return Intl.message(
      'At least 1 special character needed.',
      name: 'at_least_1_special_char',
      desc: '',
      args: [],
    );
  }

  /// `Failed to initialize map`
  String get failedToInitializeMap {
    return Intl.message(
      'Failed to initialize map',
      name: 'failedToInitializeMap',
      desc: '',
      args: [],
    );
  }

  /// `Please enable location services`
  String get pleaseEnableLocationServices {
    return Intl.message(
      'Please enable location services',
      name: 'pleaseEnableLocationServices',
      desc: '',
      args: [],
    );
  }

  /// `Location permission denied`
  String get locationPermissionDenied {
    return Intl.message(
      'Location permission denied',
      name: 'locationPermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `Location permission permanently denied. Please enable it in settings.`
  String get labelLocation {
    return Intl.message(
      'Location permission permanently denied. Please enable it in settings.',
      name: 'labelLocation',
      desc: '',
      args: [],
    );
  }

  /// `Search address...`
  String get searchAddress {
    return Intl.message(
      'Search address...',
      name: 'searchAddress',
      desc: '',
      args: [],
    );
  }

  /// `By`
  String get by {
    return Intl.message('By', name: 'by', desc: '', args: []);
  }

  /// `Please Select your pet`
  String get please_select_pet {
    return Intl.message(
      'Please Select your pet',
      name: 'please_select_pet',
      desc: '',
      args: [],
    );
  }

  /// `Choose your preferred city`
  String get choose_preferred_city {
    return Intl.message(
      'Choose your preferred city',
      name: 'choose_preferred_city',
      desc: '',
      args: [],
    );
  }

  /// `Please Select your City`
  String get please_select_city {
    return Intl.message(
      'Please Select your City',
      name: 'please_select_city',
      desc: '',
      args: [],
    );
  }

  /// `Morning Slots`
  String get morning_slots {
    return Intl.message(
      'Morning Slots',
      name: 'morning_slots',
      desc: '',
      args: [],
    );
  }

  /// `Afternoon Slots`
  String get afternoon_slots {
    return Intl.message(
      'Afternoon Slots',
      name: 'afternoon_slots',
      desc: '',
      args: [],
    );
  }

  /// `Evening Slots`
  String get evening_slots {
    return Intl.message(
      'Evening Slots',
      name: 'evening_slots',
      desc: '',
      args: [],
    );
  }

  /// `Night Slots`
  String get night_slots {
    return Intl.message('Night Slots', name: 'night_slots', desc: '', args: []);
  }

  /// `Pet Details #{number}`
  String pet_details_number(Object number) {
    return Intl.message(
      'Pet Details #$number',
      name: 'pet_details_number',
      desc: '',
      args: [number],
    );
  }

  /// `Booking ID`
  String get booking_id {
    return Intl.message('Booking ID', name: 'booking_id', desc: '', args: []);
  }

  /// `Slot Time`
  String get slot_time {
    return Intl.message('Slot Time', name: 'slot_time', desc: '', args: []);
  }

  /// `Add Pet`
  String get add_pet {
    return Intl.message('Add Pet', name: 'add_pet', desc: '', args: []);
  }

  /// `/ pet`
  String get per_pet {
    return Intl.message('/ pet', name: 'per_pet', desc: '', args: []);
  }

  /// `Pets`
  String get pets_label {
    return Intl.message('Pets', name: 'pets_label', desc: '', args: []);
  }

  /// `Order Total`
  String get order_total {
    return Intl.message('Order Total', name: 'order_total', desc: '', args: []);
  }

  /// `Remaining Amount`
  String get remaining_amount {
    return Intl.message(
      'Remaining Amount',
      name: 'remaining_amount',
      desc: '',
      args: [],
    );
  }

  /// `Pet Count`
  String get pet_count {
    return Intl.message('Pet Count', name: 'pet_count', desc: '', args: []);
  }

  /// `Pet Names`
  String get pet_names {
    return Intl.message('Pet Names', name: 'pet_names', desc: '', args: []);
  }

  /// `Completed Pets`
  String get completed_pets {
    return Intl.message(
      'Completed Pets',
      name: 'completed_pets',
      desc: '',
      args: [],
    );
  }

  /// `Remaining Pets`
  String get remaining_pets {
    return Intl.message(
      'Remaining Pets',
      name: 'remaining_pets',
      desc: '',
      args: [],
    );
  }

  /// `Payable Now (Deposit)`
  String get payable_now_deposit {
    return Intl.message(
      'Payable Now (Deposit)',
      name: 'payable_now_deposit',
      desc: '',
      args: [],
    );
  }

  /// `Time Slots`
  String get time_slots {
    return Intl.message('Time Slots', name: 'time_slots', desc: '', args: []);
  }

  /// `Select one time slot for each pet ({selected}/{total} selected)`
  String select_slot_for_each_pet(Object selected, Object total) {
    return Intl.message(
      'Select one time slot for each pet ($selected/$total selected)',
      name: 'select_slot_for_each_pet',
      desc: '',
      args: [selected, total],
    );
  }

  /// `You can select only {count} time slot(s) — one for each pet. Deselect one to change it.`
  String slot_limit_reached(Object count) {
    return Intl.message(
      'You can select only $count time slot(s) — one for each pet. Deselect one to change it.',
      name: 'slot_limit_reached',
      desc: '',
      args: [count],
    );
  }

  /// `Booking`
  String get booking {
    return Intl.message('Booking', name: 'booking', desc: '', args: []);
  }

  /// `Please select a pet type for pet {number}.`
  String select_pet_type_for_pet(Object number) {
    return Intl.message(
      'Please select a pet type for pet $number.',
      name: 'select_pet_type_for_pet',
      desc: '',
      args: [number],
    );
  }

  /// `Please select an available date.`
  String get select_available_date {
    return Intl.message(
      'Please select an available date.',
      name: 'select_available_date',
      desc: '',
      args: [],
    );
  }

  /// `Please select exactly {count} time slot(s) — one for each pet.`
  String select_exact_slots(Object count) {
    return Intl.message(
      'Please select exactly $count time slot(s) — one for each pet.',
      name: 'select_exact_slots',
      desc: '',
      args: [count],
    );
  }

  /// `Book Now`
  String get book_now {
    return Intl.message('Book Now', name: 'book_now', desc: '', args: []);
  }

  /// `Book an Appointment`
  String get book_appointment {
    return Intl.message(
      'Book an Appointment',
      name: 'book_appointment',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `Tax`
  String get tax_price {
    return Intl.message('Tax', name: 'tax_price', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `No Slots Available`
  String get no_slots_available {
    return Intl.message(
      'No Slots Available',
      name: 'no_slots_available',
      desc: '',
      args: [],
    );
  }

  /// `No appointment dates are currently available.`
  String get no_available_dates {
    return Intl.message(
      'No appointment dates are currently available.',
      name: 'no_available_dates',
      desc: '',
      args: [],
    );
  }

  /// `No bookings available`
  String get no_bookings_available {
    return Intl.message(
      'No bookings available',
      name: 'no_bookings_available',
      desc: '',
      args: [],
    );
  }

  /// `Before`
  String get before {
    return Intl.message('Before', name: 'before', desc: '', args: []);
  }

  /// `After`
  String get after {
    return Intl.message('After', name: 'after', desc: '', args: []);
  }

  /// `Update Book Now`
  String get update_book_now {
    return Intl.message(
      'Update Book Now',
      name: 'update_book_now',
      desc: '',
      args: [],
    );
  }

  /// `No before images available`
  String get no_before_images_available {
    return Intl.message(
      'No before images available',
      name: 'no_before_images_available',
      desc: '',
      args: [],
    );
  }

  /// `No after images available`
  String get no_after_images_available {
    return Intl.message(
      'No after images available',
      name: 'no_after_images_available',
      desc: '',
      args: [],
    );
  }

  /// `Your signature has been uploaded successfully!`
  String get signature_uploaded_success {
    return Intl.message(
      'Your signature has been uploaded successfully!',
      name: 'signature_uploaded_success',
      desc: '',
      args: [],
    );
  }

  /// `Please read and accept the above information to proceed`
  String get read_accept_information {
    return Intl.message(
      'Please read and accept the above information to proceed',
      name: 'read_accept_information',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get delete_account_button {
    return Intl.message(
      'Delete Account',
      name: 'delete_account_button',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.`
  String get delete_account_warning {
    return Intl.message(
      'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.',
      name: 'delete_account_warning',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Delete`
  String get confirm_delete {
    return Intl.message(
      'Confirm Delete',
      name: 'confirm_delete',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `Subscription Packages`
  String get subscription_package {
    return Intl.message(
      'Subscription Packages',
      name: 'subscription_package',
      desc: '',
      args: [],
    );
  }

  /// `BUY NOW`
  String get buy_now {
    return Intl.message('BUY NOW', name: 'buy_now', desc: '', args: []);
  }

  /// `Products`
  String get products {
    return Intl.message('Products', name: 'products', desc: '', args: []);
  }

  /// `ADD TO CART`
  String get add_to_cart {
    return Intl.message('ADD TO CART', name: 'add_to_cart', desc: '', args: []);
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Food`
  String get food {
    return Intl.message('Food', name: 'food', desc: '', args: []);
  }

  /// `Treats`
  String get treats {
    return Intl.message('Treats', name: 'treats', desc: '', args: []);
  }

  /// `Toys`
  String get toys {
    return Intl.message('Toys', name: 'toys', desc: '', args: []);
  }

  /// `Supplies`
  String get supplies {
    return Intl.message('Supplies', name: 'supplies', desc: '', args: []);
  }

  /// `AC`
  String get ac {
    return Intl.message('AC', name: 'ac', desc: '', args: []);
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Payment method supported`
  String get payment_method_supported {
    return Intl.message(
      'Payment method supported',
      name: 'payment_method_supported',
      desc: '',
      args: [],
    );
  }

  /// `Order Quantity:`
  String get order_quantity {
    return Intl.message(
      'Order Quantity:',
      name: 'order_quantity',
      desc: '',
      args: [],
    );
  }

  /// `Minimum Order Quantity`
  String get minimum_order_quantity {
    return Intl.message(
      'Minimum Order Quantity',
      name: 'minimum_order_quantity',
      desc: '',
      args: [],
    );
  }

  /// `Availability`
  String get availability {
    return Intl.message(
      'Availability',
      name: 'availability',
      desc: '',
      args: [],
    );
  }

  /// `Related Products`
  String get related_products {
    return Intl.message(
      'Related Products',
      name: 'related_products',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get view_all {
    return Intl.message('View All', name: 'view_all', desc: '', args: []);
  }

  /// `My Cart`
  String get my_cart {
    return Intl.message('My Cart', name: 'my_cart', desc: '', args: []);
  }

  /// `Clear Cart`
  String get clear_cart {
    return Intl.message('Clear Cart', name: 'clear_cart', desc: '', args: []);
  }

  /// `Order Details`
  String get order_details {
    return Intl.message(
      'Order Details',
      name: 'order_details',
      desc: '',
      args: [],
    );
  }

  /// `Apply Coupon`
  String get apply_coupon {
    return Intl.message(
      'Apply Coupon',
      name: 'apply_coupon',
      desc: '',
      args: [],
    );
  }

  /// `items`
  String get items_count {
    return Intl.message('items', name: 'items_count', desc: '', args: []);
  }

  /// `Enter your coupon code if you have one.`
  String get enter_coupon_code {
    return Intl.message(
      'Enter your coupon code if you have one.',
      name: 'enter_coupon_code',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get subtotal {
    return Intl.message('Subtotal', name: 'subtotal', desc: '', args: []);
  }

  /// `Delivery Charge`
  String get delivery_charge {
    return Intl.message(
      'Delivery Charge',
      name: 'delivery_charge',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continue_title {
    return Intl.message('Continue', name: 'continue_title', desc: '', args: []);
  }

  /// `Top up your order by`
  String get top_up_your_order_by {
    return Intl.message(
      'Top up your order by',
      name: 'top_up_your_order_by',
      desc: '',
      args: [],
    );
  }

  /// `Your order qualifies for free Delivery!`
  String get free_delivery_qualify {
    return Intl.message(
      'Your order qualifies for free Delivery!',
      name: 'free_delivery_qualify',
      desc: '',
      args: [],
    );
  }

  /// `PROCEED TO CHECKOUT`
  String get proceed_to_checkout {
    return Intl.message(
      'PROCEED TO CHECKOUT',
      name: 'proceed_to_checkout',
      desc: '',
      args: [],
    );
  }

  /// `ADD ITEMS`
  String get add_items {
    return Intl.message('ADD ITEMS', name: 'add_items', desc: '', args: []);
  }

  /// `to qualify for free shipping!`
  String get to_qualify_free_shipping {
    return Intl.message(
      'to qualify for free shipping!',
      name: 'to_qualify_free_shipping',
      desc: '',
      args: [],
    );
  }

  /// `Checkout`
  String get checkout {
    return Intl.message('Checkout', name: 'checkout', desc: '', args: []);
  }

  /// `Step 1`
  String get step_1 {
    return Intl.message('Step 1', name: 'step_1', desc: '', args: []);
  }

  /// `Billing Details`
  String get billing_details {
    return Intl.message(
      'Billing Details',
      name: 'billing_details',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your full name`
  String get please_enter_full_name {
    return Intl.message(
      'Please enter your full name',
      name: 'please_enter_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Please enter your address`
  String get please_enter_address {
    return Intl.message(
      'Please enter your address',
      name: 'please_enter_address',
      desc: '',
      args: [],
    );
  }

  /// `Select a Street ...`
  String get select_street {
    return Intl.message(
      'Select a Street ...',
      name: 'select_street',
      desc: '',
      args: [],
    );
  }

  /// `Street Address`
  String get street_address {
    return Intl.message(
      'Street Address',
      name: 'street_address',
      desc: '',
      args: [],
    );
  }

  /// `Please enter street address`
  String get please_enter_street_address {
    return Intl.message(
      'Please enter street address',
      name: 'please_enter_street_address',
      desc: '',
      args: [],
    );
  }

  /// `Apartment, suite, unit etc. (Optional)`
  String get apartment_optional {
    return Intl.message(
      'Apartment, suite, unit etc. (Optional)',
      name: 'apartment_optional',
      desc: '',
      args: [],
    );
  }

  /// `Select a Country`
  String get select_country {
    return Intl.message(
      'Select a Country',
      name: 'select_country',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Please enter city`
  String get please_enter_city {
    return Intl.message(
      'Please enter city',
      name: 'please_enter_city',
      desc: '',
      args: [],
    );
  }

  /// `State`
  String get state {
    return Intl.message('State', name: 'state', desc: '', args: []);
  }

  /// `Please enter state`
  String get please_enter_state {
    return Intl.message(
      'Please enter state',
      name: 'please_enter_state',
      desc: '',
      args: [],
    );
  }

  /// `Postcode / ZIP`
  String get postcode_zip {
    return Intl.message(
      'Postcode / ZIP',
      name: 'postcode_zip',
      desc: '',
      args: [],
    );
  }

  /// `Please enter postcode`
  String get please_enter_postcode {
    return Intl.message(
      'Please enter postcode',
      name: 'please_enter_postcode',
      desc: '',
      args: [],
    );
  }

  /// `Email address`
  String get email_address {
    return Intl.message(
      'Email address',
      name: 'email_address',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get please_enter_email {
    return Intl.message(
      'Please enter your email',
      name: 'please_enter_email',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get email_valid_message {
    return Intl.message(
      'Please enter a valid email',
      name: 'email_valid_message',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get phone {
    return Intl.message('Phone', name: 'phone', desc: '', args: []);
  }

  /// `Please enter your phone number`
  String get please_enter_phone {
    return Intl.message(
      'Please enter your phone number',
      name: 'please_enter_phone',
      desc: '',
      args: [],
    );
  }

  /// `Save my information for a faster checkout`
  String get save_information {
    return Intl.message(
      'Save my information for a faster checkout',
      name: 'save_information',
      desc: '',
      args: [],
    );
  }

  /// `Additional information`
  String get additional_information {
    return Intl.message(
      'Additional information',
      name: 'additional_information',
      desc: '',
      args: [],
    );
  }

  /// `Order notes (Optional)`
  String get order_notes_optional {
    return Intl.message(
      'Order notes (Optional)',
      name: 'order_notes_optional',
      desc: '',
      args: [],
    );
  }

  /// `SAVE AND CONTINUE`
  String get save_and_continue {
    return Intl.message(
      'SAVE AND CONTINUE',
      name: 'save_and_continue',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation`
  String get confirmation {
    return Intl.message(
      'Confirmation',
      name: 'confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Your Order Has Been Placed`
  String get order_placed {
    return Intl.message(
      'Your Order Has Been Placed',
      name: 'order_placed',
      desc: '',
      args: [],
    );
  }

  /// `Congrats {customerName}! Your order with KissableK9Care is confirmed. Details sent to your email and mobile.`
  String order_confirmation_message(Object customerName) {
    return Intl.message(
      'Congrats $customerName! Your order with KissableK9Care is confirmed. Details sent to your email and mobile.',
      name: 'order_confirmation_message',
      desc: '',
      args: [customerName],
    );
  }

  /// `CONTINUE SHOPPING`
  String get continue_shopping {
    return Intl.message(
      'CONTINUE SHOPPING',
      name: 'continue_shopping',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get amount {
    return Intl.message('Amount', name: 'amount', desc: '', args: []);
  }

  /// `Order ID`
  String get order_id {
    return Intl.message('Order ID', name: 'order_id', desc: '', args: []);
  }

  /// `Payment Type`
  String get payment_type {
    return Intl.message(
      'Payment Type',
      name: 'payment_type',
      desc: '',
      args: [],
    );
  }

  /// `Transaction Time`
  String get transaction_time {
    return Intl.message(
      'Transaction Time',
      name: 'transaction_time',
      desc: '',
      args: [],
    );
  }

  /// `My Orders`
  String get my_orders {
    return Intl.message('My Orders', name: 'my_orders', desc: '', args: []);
  }

  /// `Track Order`
  String get track_order {
    return Intl.message('Track Order', name: 'track_order', desc: '', args: []);
  }

  /// `Repeat Order`
  String get repeat_order {
    return Intl.message(
      'Repeat Order',
      name: 'repeat_order',
      desc: '',
      args: [],
    );
  }

  /// `Subscription`
  String get subscription {
    return Intl.message(
      'Subscription',
      name: 'subscription',
      desc: '',
      args: [],
    );
  }

  /// `E-commerce`
  String get e_commerce {
    return Intl.message('E-commerce', name: 'e_commerce', desc: '', args: []);
  }

  /// `Discount Amount`
  String get discount_amount {
    return Intl.message(
      'Discount Amount',
      name: 'discount_amount',
      desc: '',
      args: [],
    );
  }

  /// `New Total`
  String get new_total {
    return Intl.message('New Total', name: 'new_total', desc: '', args: []);
  }

  /// `Please enter a coupon code`
  String get please_enter_coupon_code {
    return Intl.message(
      'Please enter a coupon code',
      name: 'please_enter_coupon_code',
      desc: '',
      args: [],
    );
  }

  /// `APPLY COUPON`
  String get apply_coupon_title {
    return Intl.message(
      'APPLY COUPON',
      name: 'apply_coupon_title',
      desc: '',
      args: [],
    );
  }

  /// `Customer Name`
  String get customer_name {
    return Intl.message(
      'Customer Name',
      name: 'customer_name',
      desc: '',
      args: [],
    );
  }

  /// `Placed On`
  String get placed_on {
    return Intl.message('Placed On', name: 'placed_on', desc: '', args: []);
  }

  /// `Delivery date and time`
  String get delivery_date_time {
    return Intl.message(
      'Delivery date and time',
      name: 'delivery_date_time',
      desc: '',
      args: [],
    );
  }

  /// `Order Amount`
  String get order_amount {
    return Intl.message(
      'Order Amount',
      name: 'order_amount',
      desc: '',
      args: [],
    );
  }

  /// `Order status`
  String get order_status {
    return Intl.message(
      'Order status',
      name: 'order_status',
      desc: '',
      args: [],
    );
  }

  /// `Recipient Address`
  String get recipient_address {
    return Intl.message(
      'Recipient Address',
      name: 'recipient_address',
      desc: '',
      args: [],
    );
  }

  /// `Payment Details`
  String get payment_details {
    return Intl.message(
      'Payment Details',
      name: 'payment_details',
      desc: '',
      args: [],
    );
  }

  /// `Delivery Charges`
  String get delivery_charges {
    return Intl.message(
      'Delivery Charges',
      name: 'delivery_charges',
      desc: '',
      args: [],
    );
  }

  /// `Discount`
  String get discount {
    return Intl.message('Discount', name: 'discount', desc: '', args: []);
  }

  /// `Total Amount`
  String get total_amount {
    return Intl.message(
      'Total Amount',
      name: 'total_amount',
      desc: '',
      args: [],
    );
  }

  /// `Shopping`
  String get shopping {
    return Intl.message('Shopping', name: 'shopping', desc: '', args: []);
  }

  /// `My Subscription`
  String get my_subscription {
    return Intl.message(
      'My Subscription',
      name: 'my_subscription',
      desc: '',
      args: [],
    );
  }

  /// `Billing details is same as shipping address`
  String get billing_same_as_shipping {
    return Intl.message(
      'Billing details is same as shipping address',
      name: 'billing_same_as_shipping',
      desc: '',
      args: [],
    );
  }

  /// `Shipping Address`
  String get shipping_address {
    return Intl.message(
      'Shipping Address',
      name: 'shipping_address',
      desc: '',
      args: [],
    );
  }

  /// `Billing Address`
  String get billing_address {
    return Intl.message(
      'Billing Address',
      name: 'billing_address',
      desc: '',
      args: [],
    );
  }

  /// `Note : Pay 50% today to confirm your booking. The remaining amount can be paid once the service is completed`
  String get payment_note {
    return Intl.message(
      'Note : Pay 50% today to confirm your booking. The remaining amount can be paid once the service is completed',
      name: 'payment_note',
      desc: '',
      args: [],
    );
  }

  /// `Add a Tip`
  String get add_tip_title {
    return Intl.message('Add a Tip', name: 'add_tip_title', desc: '', args: []);
  }

  /// `Tips are optional and go directly to support our team. Thank you for your appreciation!`
  String get tip_description {
    return Intl.message(
      'Tips are optional and go directly to support our team. Thank you for your appreciation!',
      name: 'tip_description',
      desc: '',
      args: [],
    );
  }

  /// `Tip Amount`
  String get tip_amount_label {
    return Intl.message(
      'Tip Amount',
      name: 'tip_amount_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter tip amount`
  String get tip_amount_hint {
    return Intl.message(
      'Enter tip amount',
      name: 'tip_amount_hint',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid tip amount`
  String get tip_invalid_error {
    return Intl.message(
      'Please enter a valid tip amount',
      name: 'tip_invalid_error',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Advance Amount`
  String get host_advance_amount {
    return Intl.message(
      'Advance Amount',
      name: 'host_advance_amount',
      desc: '',
      args: [],
    );
  }

  /// `km away`
  String get km_away {
    return Intl.message('km away', name: 'km_away', desc: '', args: []);
  }

  /// `Login Required`
  String get login_required {
    return Intl.message(
      'Login Required',
      name: 'login_required',
      desc: '',
      args: [],
    );
  }

  /// `Please login or create an account to continue.`
  String get login_continue_message {
    return Intl.message(
      'Please login or create an account to continue.',
      name: 'login_continue_message',
      desc: '',
      args: [],
    );
  }

  /// `Login / Sign Up`
  String get login_sign_up {
    return Intl.message(
      'Login / Sign Up',
      name: 'login_sign_up',
      desc: '',
      args: [],
    );
  }

  /// `Continue as Guest`
  String get continue_as_guest {
    return Intl.message(
      'Continue as Guest',
      name: 'continue_as_guest',
      desc: '',
      args: [],
    );
  }

  /// `The host id field is required.`
  String get host_id_required {
    return Intl.message(
      'The host id field is required.',
      name: 'host_id_required',
      desc: '',
      args: [],
    );
  }

  /// `The price field is required.`
  String get price_required {
    return Intl.message(
      'The price field is required.',
      name: 'price_required',
      desc: '',
      args: [],
    );
  }

  /// `The tax percentage field is required.`
  String get tax_percentage_required {
    return Intl.message(
      'The tax percentage field is required.',
      name: 'tax_percentage_required',
      desc: '',
      args: [],
    );
  }

  /// `The total price field is required.`
  String get total_price_required {
    return Intl.message(
      'The total price field is required.',
      name: 'total_price_required',
      desc: '',
      args: [],
    );
  }

  /// `The pet type field is required.`
  String get pet_type_required {
    return Intl.message(
      'The pet type field is required.',
      name: 'pet_type_required',
      desc: '',
      args: [],
    );
  }

  /// `The city field is required.`
  String get city_required {
    return Intl.message(
      'The city field is required.',
      name: 'city_required',
      desc: '',
      args: [],
    );
  }

  /// `The selected city is invalid.`
  String get invalid_city {
    return Intl.message(
      'The selected city is invalid.',
      name: 'invalid_city',
      desc: '',
      args: [],
    );
  }

  /// `The date field is required.`
  String get date_required {
    return Intl.message(
      'The date field is required.',
      name: 'date_required',
      desc: '',
      args: [],
    );
  }

  /// `The slot id field is required.`
  String get slot_id_required {
    return Intl.message(
      'The slot id field is required.',
      name: 'slot_id_required',
      desc: '',
      args: [],
    );
  }

  /// `The selected slot id is invalid.`
  String get invalid_slot_id {
    return Intl.message(
      'The selected slot id is invalid.',
      name: 'invalid_slot_id',
      desc: '',
      args: [],
    );
  }

  /// `Same date and time slot can't be booked.`
  String get same_date_slot_booked {
    return Intl.message(
      'Same date and time slot can\'t be booked.',
      name: 'same_date_slot_booked',
      desc: '',
      args: [],
    );
  }

  /// `Booked successfully.`
  String get booking_success {
    return Intl.message(
      'Booked successfully.',
      name: 'booking_success',
      desc: '',
      args: [],
    );
  }

  /// `The selected pet type is invalid.`
  String get invalid_pet_type {
    return Intl.message(
      'The selected pet type is invalid.',
      name: 'invalid_pet_type',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get success {
    return Intl.message('Success', name: 'success', desc: '', args: []);
  }

  /// `Signature uploaded successfully.`
  String get signature_uploaded_success_message {
    return Intl.message(
      'Signature uploaded successfully.',
      name: 'signature_uploaded_success_message',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Please draw a signature first`
  String get please_draw_signature_first {
    return Intl.message(
      'Please draw a signature first',
      name: 'please_draw_signature_first',
      desc: '',
      args: [],
    );
  }

  /// `Failed to generate signature image`
  String get failed_to_generate_signature_image {
    return Intl.message(
      'Failed to generate signature image',
      name: 'failed_to_generate_signature_image',
      desc: '',
      args: [],
    );
  }

  /// `Signature image is too large`
  String get signature_image_too_large {
    return Intl.message(
      'Signature image is too large',
      name: 'signature_image_too_large',
      desc: '',
      args: [],
    );
  }

  /// `The booking id field is required.`
  String get booking_id_required {
    return Intl.message(
      'The booking id field is required.',
      name: 'booking_id_required',
      desc: '',
      args: [],
    );
  }

  /// `The booking id must be an integer.`
  String get booking_id_integer {
    return Intl.message(
      'The booking id must be an integer.',
      name: 'booking_id_integer',
      desc: '',
      args: [],
    );
  }

  /// `The selected booking id is invalid.`
  String get invalid_booking_id {
    return Intl.message(
      'The selected booking id is invalid.',
      name: 'invalid_booking_id',
      desc: '',
      args: [],
    );
  }

  /// `The your name field is required.`
  String get your_name_required {
    return Intl.message(
      'The your name field is required.',
      name: 'your_name_required',
      desc: '',
      args: [],
    );
  }

  /// `The your name must be a string.`
  String get your_name_string {
    return Intl.message(
      'The your name must be a string.',
      name: 'your_name_string',
      desc: '',
      args: [],
    );
  }

  /// `The your name may not be greater than 255 characters.`
  String get your_name_max_length {
    return Intl.message(
      'The your name may not be greater than 255 characters.',
      name: 'your_name_max_length',
      desc: '',
      args: [],
    );
  }

  /// `The residence must be a string.`
  String get residence_string {
    return Intl.message(
      'The residence must be a string.',
      name: 'residence_string',
      desc: '',
      args: [],
    );
  }

  /// `The residence may not be greater than 255 characters.`
  String get residence_max_length {
    return Intl.message(
      'The residence may not be greater than 255 characters.',
      name: 'residence_max_length',
      desc: '',
      args: [],
    );
  }

  /// `The phone field is required.`
  String get phone_required {
    return Intl.message(
      'The phone field is required.',
      name: 'phone_required',
      desc: '',
      args: [],
    );
  }

  /// `The phone must be a string.`
  String get phone_string {
    return Intl.message(
      'The phone must be a string.',
      name: 'phone_string',
      desc: '',
      args: [],
    );
  }

  /// `The phone may not be greater than 20 characters.`
  String get phone_max_length {
    return Intl.message(
      'The phone may not be greater than 20 characters.',
      name: 'phone_max_length',
      desc: '',
      args: [],
    );
  }

  /// `The pet name must be a string.`
  String get pet_name_string {
    return Intl.message(
      'The pet name must be a string.',
      name: 'pet_name_string',
      desc: '',
      args: [],
    );
  }

  /// `The pet name may not be greater than 255 characters.`
  String get pet_name_max_length {
    return Intl.message(
      'The pet name may not be greater than 255 characters.',
      name: 'pet_name_max_length',
      desc: '',
      args: [],
    );
  }

  /// `The age must be an integer.`
  String get age_integer {
    return Intl.message(
      'The age must be an integer.',
      name: 'age_integer',
      desc: '',
      args: [],
    );
  }

  /// `The breed must be a string.`
  String get breed_string {
    return Intl.message(
      'The breed must be a string.',
      name: 'breed_string',
      desc: '',
      args: [],
    );
  }

  /// `The breed may not be greater than 255 characters.`
  String get breed_max_length {
    return Intl.message(
      'The breed may not be greater than 255 characters.',
      name: 'breed_max_length',
      desc: '',
      args: [],
    );
  }

  /// `The health must be a string.`
  String get health_string {
    return Intl.message(
      'The health must be a string.',
      name: 'health_string',
      desc: '',
      args: [],
    );
  }

  /// `The email field is required.`
  String get email_required {
    return Intl.message(
      'The email field is required.',
      name: 'email_required',
      desc: '',
      args: [],
    );
  }

  /// `The email must be a valid email address.`
  String get email_invalid {
    return Intl.message(
      'The email must be a valid email address.',
      name: 'email_invalid',
      desc: '',
      args: [],
    );
  }

  /// `The agree field is required.`
  String get agree_required {
    return Intl.message(
      'The agree field is required.',
      name: 'agree_required',
      desc: '',
      args: [],
    );
  }

  /// `The agree field must be true or false.`
  String get agree_boolean {
    return Intl.message(
      'The agree field must be true or false.',
      name: 'agree_boolean',
      desc: '',
      args: [],
    );
  }

  /// `The signature field is required.`
  String get signature_required {
    return Intl.message(
      'The signature field is required.',
      name: 'signature_required',
      desc: '',
      args: [],
    );
  }

  /// `Agreement stored successfully`
  String get agreement_stored_successfully {
    return Intl.message(
      'Agreement stored successfully',
      name: 'agreement_stored_successfully',
      desc: '',
      args: [],
    );
  }

  /// `The host id must be an integer.`
  String get host_id_integer {
    return Intl.message(
      'The host id must be an integer.',
      name: 'host_id_integer',
      desc: '',
      args: [],
    );
  }

  /// `The selected host id is invalid.`
  String get invalid_host_id {
    return Intl.message(
      'The selected host id is invalid.',
      name: 'invalid_host_id',
      desc: '',
      args: [],
    );
  }

  /// `The amount field is required.`
  String get amount_required {
    return Intl.message(
      'The amount field is required.',
      name: 'amount_required',
      desc: '',
      args: [],
    );
  }

  /// `The amount must be a number.`
  String get amount_number {
    return Intl.message(
      'The amount must be a number.',
      name: 'amount_number',
      desc: '',
      args: [],
    );
  }

  /// `The amount must be at least 1.`
  String get amount_minimum {
    return Intl.message(
      'The amount must be at least 1.',
      name: 'amount_minimum',
      desc: '',
      args: [],
    );
  }

  /// `The payment method field is required.`
  String get payment_method_required {
    return Intl.message(
      'The payment method field is required.',
      name: 'payment_method_required',
      desc: '',
      args: [],
    );
  }

  /// `The payment method must be a string.`
  String get payment_method_string {
    return Intl.message(
      'The payment method must be a string.',
      name: 'payment_method_string',
      desc: '',
      args: [],
    );
  }

  /// `The payment method may not be greater than 50 characters.`
  String get payment_method_max_length {
    return Intl.message(
      'The payment method may not be greater than 50 characters.',
      name: 'payment_method_max_length',
      desc: '',
      args: [],
    );
  }

  /// `The transaction id field is required.`
  String get transaction_id_required {
    return Intl.message(
      'The transaction id field is required.',
      name: 'transaction_id_required',
      desc: '',
      args: [],
    );
  }

  /// `The transaction id must be a string.`
  String get transaction_id_string {
    return Intl.message(
      'The transaction id must be a string.',
      name: 'transaction_id_string',
      desc: '',
      args: [],
    );
  }

  /// `Booking not found`
  String get booking_not_found {
    return Intl.message(
      'Booking not found',
      name: 'booking_not_found',
      desc: '',
      args: [],
    );
  }

  /// `Booking already fully paid`
  String get booking_already_fully_paid {
    return Intl.message(
      'Booking already fully paid',
      name: 'booking_already_fully_paid',
      desc: '',
      args: [],
    );
  }

  /// `Payment successfully processed`
  String get payment_successfully_processed {
    return Intl.message(
      'Payment successfully processed',
      name: 'payment_successfully_processed',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, we couldn’t find that user.`
  String get user_not_found {
    return Intl.message(
      'Sorry, we couldn’t find that user.',
      name: 'user_not_found',
      desc: '',
      args: [],
    );
  }

  /// `The phone no field is required.`
  String get phone_no_required {
    return Intl.message(
      'The phone no field is required.',
      name: 'phone_no_required',
      desc: '',
      args: [],
    );
  }

  /// `Profile Updated Successfully`
  String get profile_updated_successfully {
    return Intl.message(
      'Profile Updated Successfully',
      name: 'profile_updated_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Profile update failed`
  String get profile_update_failed {
    return Intl.message(
      'Profile update failed',
      name: 'profile_update_failed',
      desc: '',
      args: [],
    );
  }

  /// `The email has already been taken.`
  String get email_already_taken {
    return Intl.message(
      'The email has already been taken.',
      name: 'email_already_taken',
      desc: '',
      args: [],
    );
  }

  /// `The name field is required.`
  String get name_required {
    return Intl.message(
      'The name field is required.',
      name: 'name_required',
      desc: '',
      args: [],
    );
  }

  /// `The type field is required.`
  String get type_required {
    return Intl.message(
      'The type field is required.',
      name: 'type_required',
      desc: '',
      args: [],
    );
  }

  /// `The type must be an integer.`
  String get type_integer {
    return Intl.message(
      'The type must be an integer.',
      name: 'type_integer',
      desc: '',
      args: [],
    );
  }

  /// `The selected type is invalid.`
  String get invalid_type {
    return Intl.message(
      'The selected type is invalid.',
      name: 'invalid_type',
      desc: '',
      args: [],
    );
  }

  /// `The city must be an integer.`
  String get city_integer {
    return Intl.message(
      'The city must be an integer.',
      name: 'city_integer',
      desc: '',
      args: [],
    );
  }

  /// `The appointment date field is required.`
  String get appointment_date_required {
    return Intl.message(
      'The appointment date field is required.',
      name: 'appointment_date_required',
      desc: '',
      args: [],
    );
  }

  /// `The slot id must be an integer.`
  String get slot_id_integer {
    return Intl.message(
      'The slot id must be an integer.',
      name: 'slot_id_integer',
      desc: '',
      args: [],
    );
  }

  /// `Editing not allowed: Technician has already been assigned to this booking.`
  String get editing_not_allowed_technician_assigned {
    return Intl.message(
      'Editing not allowed: Technician has already been assigned to this booking.',
      name: 'editing_not_allowed_technician_assigned',
      desc: '',
      args: [],
    );
  }

  /// `Booking updated successfully`
  String get booking_updated_successfully {
    return Intl.message(
      'Booking updated successfully',
      name: 'booking_updated_successfully',
      desc: '',
      args: [],
    );
  }

  /// `The phone must be between 8 and 13 characters.`
  String get phone_between_8_13 {
    return Intl.message(
      'The phone must be between 8 and 13 characters.',
      name: 'phone_between_8_13',
      desc: '',
      args: [],
    );
  }

  /// `The message field is required.`
  String get message_required {
    return Intl.message(
      'The message field is required.',
      name: 'message_required',
      desc: '',
      args: [],
    );
  }

  /// `Thank you, your message has been received and we will get in touch with you.`
  String get contact_message_success {
    return Intl.message(
      'Thank you, your message has been received and we will get in touch with you.',
      name: 'contact_message_success',
      desc: '',
      args: [],
    );
  }

  /// `The old password field is required.`
  String get old_password_required {
    return Intl.message(
      'The old password field is required.',
      name: 'old_password_required',
      desc: '',
      args: [],
    );
  }

  /// `The old password must be a string.`
  String get old_password_string {
    return Intl.message(
      'The old password must be a string.',
      name: 'old_password_string',
      desc: '',
      args: [],
    );
  }

  /// `The password field is required.`
  String get password_required {
    return Intl.message(
      'The password field is required.',
      name: 'password_required',
      desc: '',
      args: [],
    );
  }

  /// `The confirm password field is required.`
  String get confirm_password_required_message {
    return Intl.message(
      'The confirm password field is required.',
      name: 'confirm_password_required_message',
      desc: '',
      args: [],
    );
  }

  /// `The confirm password and password must match.`
  String get confirm_password_mismatch {
    return Intl.message(
      'The confirm password and password must match.',
      name: 'confirm_password_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `Old password is incorrect`
  String get old_password_incorrect {
    return Intl.message(
      'Old password is incorrect',
      name: 'old_password_incorrect',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully`
  String get password_changed_successfully {
    return Intl.message(
      'Password changed successfully',
      name: 'password_changed_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get email_required_simple {
    return Intl.message(
      'Email is required',
      name: 'email_required_simple',
      desc: '',
      args: [],
    );
  }

  /// `Please check your email for your login details`
  String get check_email_login_details {
    return Intl.message(
      'Please check your email for your login details',
      name: 'check_email_login_details',
      desc: '',
      args: [],
    );
  }

  /// `Logout Successfully`
  String get logout_successfully {
    return Intl.message(
      'Logout Successfully',
      name: 'logout_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Failed to send OTP email.`
  String get failed_send_otp_email {
    return Intl.message(
      'Failed to send OTP email.',
      name: 'failed_send_otp_email',
      desc: '',
      args: [],
    );
  }

  /// `User OTP not verified. Please verify OTP first`
  String get user_otp_not_verified {
    return Intl.message(
      'User OTP not verified. Please verify OTP first',
      name: 'user_otp_not_verified',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect password`
  String get incorrect_password {
    return Intl.message(
      'Incorrect password',
      name: 'incorrect_password',
      desc: '',
      args: [],
    );
  }

  /// `Login Successful`
  String get login_successful {
    return Intl.message(
      'Login Successful',
      name: 'login_successful',
      desc: '',
      args: [],
    );
  }

  /// `The user id field is required.`
  String get user_id_required {
    return Intl.message(
      'The user id field is required.',
      name: 'user_id_required',
      desc: '',
      args: [],
    );
  }

  /// `The selected user id is invalid.`
  String get invalid_user_id {
    return Intl.message(
      'The selected user id is invalid.',
      name: 'invalid_user_id',
      desc: '',
      args: [],
    );
  }

  /// `OTP resent successfully`
  String get otp_resent_successfully {
    return Intl.message(
      'OTP resent successfully',
      name: 'otp_resent_successfully',
      desc: '',
      args: [],
    );
  }

  /// `The otp field is required.`
  String get otp_required {
    return Intl.message(
      'The otp field is required.',
      name: 'otp_required',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect OTP`
  String get incorrect_otp {
    return Intl.message(
      'Incorrect OTP',
      name: 'incorrect_otp',
      desc: '',
      args: [],
    );
  }

  /// `Registered Successfully`
  String get registered_successfully {
    return Intl.message(
      'Registered Successfully',
      name: 'registered_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Failed to resend OTP. Please try again.`
  String get failed_resend_otp {
    return Intl.message(
      'Failed to resend OTP. Please try again.',
      name: 'failed_resend_otp',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'fr'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
