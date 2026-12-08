import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/signup/signup_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/packages/resources/src/theme/theme.dart';
import 'package:kissable_userapp/src/features/settings/privacy_policy/privacy_policy_view.dart';
import 'package:kissable_userapp/src/features/settings/terms_and_condition/terms_and_condition_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final SignUpController signUpController = Get.put(SignUpController());

  @override
  void initState() {
    // signUpController.firstNameController.text = "mansi";
    // signUpController.lastNameController.text = "patel";
    // signUpController.emailController.text = "mansi@gmail.com";
    // signUpController.phoneController.text = "1234567890";
    // signUpController.passwordController.text = "Mansi@123";
    // signUpController.confirmPasswordController.text = "Mansi@123";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: signUpController.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Gap(context.topPadding),
                  ImageFromAsset(AppIcons.appLogo),
                  Gap(42),
                  CommonText.semiBold(
                    S.current.signUp.toUpperCase(),
                    size: 24,
                    color: context.colorScheme.primary,
                  ),
                  Gap(24),
                  CommonTextField(
                    hintText: S.current.first_name,
                    controller: signUpController.firstNameController,
                    keyboardType: TextInputType.name,
                    validator:
                        (value) =>
                    signUpController.utils.isValidName(value ?? '')
                        ? null
                        : S.current.enter_first_name,
                  ),
                  Gap(16),
                  CommonTextField(
                    hintText: S.current.last_name,
                    controller: signUpController.lastNameController,
                    keyboardType: TextInputType.name,
                    validator:
                        (value) =>
                    signUpController.utils.isValidName(value ?? '')
                        ? null
                        : S.current.enter_last_name,
                  ),
                  Gap(16),
                  CommonTextField(
                    hintText: S.current.email,
                    controller: signUpController.emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator:
                        (value) =>
                    signUpController.utils.isValidEmail(value ?? '')
                        ? null
                        : S.current.please_enter_correct_email,
                  ),
                  Gap(16),
                  CommonTextField(
                    hintText: '${S.current.phone_number} (Optional)',
                    controller: signUpController.phoneController,
                    maxLength: 10,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return null;
                      }
                      return signUpController.utils.isValidMobile(value)
                          ? null
                          : S.current.enter_phone_number_1;
                    },
                  ),
                  Gap(16),
                  CommonTextField(
                    hintText: S.current.password,
                    controller: signUpController.passwordController,
                    obscureText: true,
                    validator:
                        (value) =>
                    signUpController.utils.isValidPassword(value ?? '')
                        ? null
                        : S.current.error_password_title,
                  ),
                  Gap(16),
                  CommonTextField(
                    hintText: S.current.confirm_password,
                    controller: signUpController.confirmPasswordController,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return S.current.confirm_password_required;
                      }
                      if (value != signUpController.passwordController.text) {
                        return S.current.passwords_do_not_match;
                      }
                      return null;
                    },
                  ),
                  Gap(43),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() {
                        return Checkbox(
                          activeColor: context.colorScheme.onSurface,
                          checkColor: context.colorScheme.surface,
                          side: BorderSide(
                            color: context.colorScheme.onSurface,
                            width: 2,
                            style: BorderStyle.solid,
                          ),
                          //fillColor: WidgetStatePropertyAll(context.colorScheme.onSurface),
                          value: signUpController.isAcceptTerms.value,
                          onChanged: (value) {
                            signUpController.isAcceptTerms.value =
                            !signUpController.isAcceptTerms.value;
                          },
                        );
                      }),
                      Gap(9),
                      Flexible(
                        child: RichText(
                          text: TextSpan(
                            text: S.current.accept_terms,
                            style: TextStyle(
                              color: context.colorScheme.onSurface,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppTheme.kFontFamily,
                            ),
                            children: [
                              TextSpan(
                                text: S.current.terms_and_conditions,
                                recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) => TermsAndConditionView(),
                                      ),
                                    );
                                  },
                                style: TextStyle(
                                  color: context.colorScheme.onSurface,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppTheme.kFontFamily,
                                  decoration: TextDecoration.underline,
                                  decorationColor:
                                  context.colorScheme.onSurface,
                                ),
                              ),
                              TextSpan(
                                text: S.current.and,
                                recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    /* Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) => SignupView(),
                                      ),
                                    );*/
                                  },
                                style: TextStyle(
                                  color: context.colorScheme.onSurface,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppTheme.kFontFamily,
                                ),
                              ),
                              TextSpan(
                                text: S.current.privacy_policy,
                                recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => PrivacyPolicyView(),
                                      ),
                                    );
                                  },
                                style: TextStyle(
                                  color: context.colorScheme.onSurface,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppTheme.kFontFamily,
                                  decoration: TextDecoration.underline,
                                  decorationColor:
                                  context.colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(32),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() {
                        return Checkbox(
                          activeColor: context.colorScheme.onSurface,
                          checkColor: context.colorScheme.surface,
                          side: BorderSide(
                            color: context.colorScheme.onSurface,
                            width: 2,
                            style: BorderStyle.solid,
                          ),
                          //fillColor: WidgetStatePropertyAll(context.colorScheme.onSurface),
                          value: signUpController.isAgree.value,
                          onChanged: (value) {
                            setState(() {
                              signUpController.isAgree.value =
                              !signUpController.isAgree.value;
                            });
                          },
                        );
                      }),
                      Gap(9),
                      Flexible(
                        child: CommonText.regular(
                          S.current.agree_marketing,
                          size: 14,
                        ),
                      ),
                    ],
                  ),
                  Gap(31),
                  Obx(() {
                    return PrimaryButton(
                      isLoading: signUpController.isLoading.value,
                      // onPressed: () {
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(builder: (_) => OtpVerificationView()),
                      //   );
                      // },
                      onPressed: () {
                        // Check if terms are accepted first
                        if (!signUpController.isAcceptTerms.value) {
                          Get.snackbar(
                            "Error",
                            "Please accept the terms and conditions to continue",
                            snackPosition: SnackPosition.TOP,
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                            duration: Duration(seconds: 3),
                          );
                          return;
                        }

                        // Safe null check for form validation
                        if (signUpController.formKey.currentState?.validate() ==
                            true) {
                          signUpController.createUser();
                        }
                      },
                      label: S.current.sign_up.toUpperCase(),
                    );
                  }),
                  Gap(65),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: S.current.already_have_account,
                        style: TextStyle(
                          color: context.colorScheme.onSurface,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppTheme.kFontFamily,
                        ),
                        children: [
                          TextSpan(
                            text: S.current.log_in,
                            recognizer:
                            TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pop(context);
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
                  Gap(50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
