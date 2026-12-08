import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/forgot_password/forgot_password_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/theme/theme.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class ForgotPasswordView extends StatefulWidget {
  final bool? checkLogin;
  const ForgotPasswordView({super.key, this.checkLogin});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final ForgotPassWordController controller = Get.put(
    ForgotPassWordController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
            return BottomPersistenceButton(
              isLoading: controller.isForgotPassword.value,
              onPressed: () {
                if (controller.formKey.currentState
                    ?.validate() ==
                    true) {
                  controller.forgotPassword();
                }
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (_) => CreateNewPasswordView()),
                // );
              },
              label: S.current.send_code.toUpperCase(),
            );
          }),
          widget.checkLogin == true?SizedBox():RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
              text: S.current.remember_password,
              style: TextStyle(
                color: context.colorScheme.onSurface,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: AppTheme.kFontFamily,
              ),
              children: [
                TextSpan(
                  text: S.current.login,
                  recognizer:
                  TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.pop(context);
                      // Navigator.pushAndRemoveUntil(context, newRoute, predicate)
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
          Gap(40),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(context.topPadding + 24),
              CommonText.semiBold(
                S.current.forgot_password.toUpperCase(),
                size: 24,
                color: context.colorScheme.primary,
              ),
              Gap(12),
              CommonText.regular(
                S.current.forgot_password_message,
                size: 14,
                // color: context.colorScheme.primary,
              ),
              Gap(15),
              CommonTextField(
                hintText: S.current.enter_email,
                controller: controller.forGotPasswordEmailCtrl,
                validator:
                    (value) =>
                controller.utils.isValidEmail(value ?? '')
                    ? null
                    : S.current.please_enter_correct_email,
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
