import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/auth/login/login_view.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

/// Call this wherever a login-required action is triggered.
/// If the user is authenticated the [action] runs immediately.
/// Otherwise a bottom-sheet prompt is shown with Login / Continue as Guest.
void requireLogin(VoidCallback action) {
  final storedToken = (GetStorage().read('access_token') ?? '').toString().trim();
  if (storedToken.isNotEmpty) {
    AuthController auth;
    try {
      auth = Get.find<AuthController>();
    } catch (_) {
      auth = Get.put(AuthController(), permanent: true);
    }
    if (auth.token.value.trim().isEmpty) {
      auth.token.value = storedToken;
      auth.isLoggedIn.value = true;
    }
    action();
    return;
  }
  Get.bottomSheet(
    Builder(
      builder: (context) {
        final primary = Theme.of(context).colorScheme.primary;
        return Container(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Icon(Icons.lock_outline, size: 48, color: primary),
              const SizedBox(height: 12),
              CommonText.semiBold(
                S.current.login_required,
                size: 18,
                color: Colors.black87,
              ),
              const SizedBox(height: 8),
              CommonText.regular(
                S.current.login_continue_message,
                // 'Please login or create an account to continue.',
                size: 14,
                color: Colors.grey,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  label: S.current.login_sign_up,
                  fontSize: 16,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  onPressed: () {
                    Get.back();
                    Get.to(() => LoginView());
                  },
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () => Get.back(),
                  child: CommonText.semiBold(
                    S.current.continue_as_guest,
                    size: 16,
                    color: primary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
    isScrollControlled: true,
  );
}


// Auth Controller using GetX
class AuthController extends GetxController {
  final _box = GetStorage();

  // Observable variables
  var isLoggedIn = false.obs;
  var token = ''.obs;
  var userId = ''.obs;
  var userEmail = ''.obs;
  var isLoading = false.obs;

  // Keys for storage
  static const String _tokenKey = 'access_token';
  static const String _userIdKey = 'user_id';
  static const String _userEmailKey = 'user_email';

  @override
  void onInit() {
    super.onInit();
    _loadStoredData();
  }

  // Load stored data on app start
  void _loadStoredData() {
    token.value = _box.read(_tokenKey) ?? '';
    userId.value = _box.read(_userIdKey) ?? '';
    userEmail.value = _box.read(_userEmailKey) ?? '';
    isLoggedIn.value = token.value.isNotEmpty;
  }

  // Store token and user data
  Future<void> storeUserData({
    required String accessToken,
    required String id,
    required String email,
  }) async {
    await _box.write(_tokenKey, accessToken);
    await _box.write(_userIdKey, id);
    await _box.write(_userEmailKey, email);

    // Update observable variables
    token.value = accessToken;
    userId.value = id;
    userEmail.value = email;
    isLoggedIn.value = true;
  }

  // Clear all data (logout)
  Future<void> logout() async {
    await _box.remove(_tokenKey);
    await _box.remove(_userIdKey);
    await _box.remove(_userEmailKey);

    // Reset observable variables
    token.value = '';
    userId.value = '';
    userEmail.value = '';
    isLoggedIn.value = false;

    debugPrint("token : ${token.value}");
    // Navigate to home as guest
    Get.offAll(() => MainView(option: BottomNavigationOption.home));
  }

  // Get token for API calls
  String? getToken() {
    return token.value.isEmpty ? null : token.value;
  }

  String? getUserId() {
    return userId.value.isEmpty ? null : userId.value;
  }
  bool get isAuthenticated => isLoggedIn.value;

}