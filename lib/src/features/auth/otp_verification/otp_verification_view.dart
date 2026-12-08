import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/otp_verification/otp_verification_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/packages/resources/src/theme/theme.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class OtpVerificationView extends StatefulWidget {
  final String emailId;
  final String userId;

  const OtpVerificationView({
    super.key,
    required this.emailId,
    required this.userId,
  });

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  final OtpVerificationController otpVerificationController = Get.put(
    OtpVerificationController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Form(
            key: otpVerificationController.formKey,
            child: Column(
              children: [
                Gap(context.topPadding),
                ImageFromAsset(AppIcons.appLogo),
                Gap(52),
                CommonText.semiBold(
                  S.current.otpVerify.toUpperCase(),
                  size: 24,
                  color: context.colorScheme.primary,
                ),
                Gap(24),
                CommonText.regular(
                  S.current.otp_sent(widget.emailId),
                  size: 14,
                  // color: context.colorScheme.primary,
                ),
                Gap(25),
                CommonTextField(
                  hintText: S.current.enter_otp_here,
                  controller: otpVerificationController.otpController,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly
                  ],
                //  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.please_enter_otp;
                    }
                    return null;
                  },
                ),
                Gap(18),
                Obx(() {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: RichText(
                      textAlign: TextAlign.start,
                      text: TextSpan(
                        text: S.current.didnt_receive_code,
                        style: TextStyle(
                          color: context.colorScheme.onSurface,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppTheme.kFontFamily,
                        ),
                        children: [
                          TextSpan(
                            text: S.current.resend_code,
                            recognizer: TapGestureRecognizer()
                              ..onTap = otpVerificationController.isReSendCode
                                  .value ? () {} : () {
                                otpVerificationController.resendOtp(
                                  userId: widget.userId,
                                );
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
                  );
                }),
                Gap(30),
                Obx(() {
                  return otpVerificationController.isReSendCode.value
                      ? CircularProgressIndicator()
                      : SizedBox();
                }),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Obx(() {
        return BottomPersistenceButton(
          isLoading: otpVerificationController.isLoading.value,
          onPressed: () {
            // otpVerificationController.verifyOtp(widget.emailId);
            if (otpVerificationController.formKey.currentState?.validate() ==
                true) {
              otpVerificationController.verifyOtp(widget.emailId);
            }
          },
          label: S.current.verify.toUpperCase(),
        );
      }),
    );
  }
}
