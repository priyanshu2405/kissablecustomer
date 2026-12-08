import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/login/login_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/firebase_api/firebase_api.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:gap/gap.dart';
import 'package:kissable_userapp/packages/resources/src/theme/theme.dart';
import 'package:kissable_userapp/src/features/auth/forgot_password/forgot_password_view.dart';
import 'package:kissable_userapp/src/features/auth/signup/signup_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginController loginController = Get.put(LoginController());

  @override
  void initState() {
    super.initState();
    loginController.emailController.clear();
    loginController.passwordController.clear();
    initApp();
  }

  Future<void> initApp() async {
    final notificationService = NotificationService();
    await notificationService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: loginController.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Image(image: AssetImage(AppIcons.appLogo)),
                  ImageFromAsset(AppIcons.appLogo),
                  Gap(52),
                  CommonText.semiBold(
                    S.current.signIn.toUpperCase(),
                    size: 24,
                    color: context.colorScheme.primary,
                  ),
                  Gap(24),
                  CommonTextField(
                    hintText: S.current.email,
                    controller: loginController.emailController,
                    validator:
                        (value) =>
                            loginController.utils.isValidEmail(value ?? '')
                                ? null
                                : S.current.please_enter_correct_email,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  Gap(16),
                  CommonTextField(
                    hintText: S.current.password,
                    validator:
                        (value) => loginController.validatePassword(value),
                    controller: loginController.passwordController,
                    obscureText: true,
                  ),
                  Gap(11),
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: () {
                       Get.to(()=>ForgotPasswordView());
                      },
                      child: CommonText.regular(
                        S.current.forgotPassword,
                        size: 14,
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ),
                  Gap(28),
                  Obx(() {
                    return PrimaryButton(
                      isLoading: loginController.isLoading.value,
                      // onPressed: () {
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(builder: (_) => SelectLocationView()),
                      //   );
                      // },
                      onPressed: () async {
                        await loginController
                            .loginUser(context, loginController.formKey)
                            .then((_) {
                              FocusScope.of(context).unfocus();
                            });

                      },
                      label: S.current.signIn.toUpperCase(),
                    );
                  }),
                  Gap(64),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: S.current.dont_have_account,
                        style: TextStyle(
                          color: context.colorScheme.onSurface,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppTheme.kFontFamily,
                        ),
                        children: [
                          TextSpan(
                            text: S.current.sign_up,
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.to(()=>SignupView());
                                  },
                            style: TextStyle(
                              color: context.colorScheme.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppTheme.kFontFamily,
                              decoration: TextDecoration.underline,
                              decorationColor: context.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
