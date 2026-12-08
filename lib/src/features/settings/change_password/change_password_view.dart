import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/change_password/change_password_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/auth/forgot_password/forgot_password_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final ChangePasswordController changePasswordController = Get.put(ChangePasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.change_password,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
            return BottomPersistenceButton(
              isLoading: changePasswordController.isLoading.value,
              onPressed: () async {
                await changePasswordController.changePasswordUser(
                  context,
                  changePasswordController.formKey,
                )
                    .then((_) {
                  FocusScope.of(context).unfocus();
                });
              },
              label: S.current.update_password.toUpperCase(),
            );
          }),
          InkWell(
            onTap:  (){
              Get.to(()=>ForgotPasswordView(checkLogin: true,));
            },
            child: CommonText.regular(
              // "Forgot your Password",
              S.current.forgotPassword,
              color: context.colorScheme.onInverseSurface,
              size: 14,
            ),
          ),
          Gap(30),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: changePasswordController.formKey,
            child: Column(
              children: [
                Gap(21),
                CommonTextField(
                  hintText: S.current.enter_current_password,
                  labelText: S.current.current_password,
                  controller: changePasswordController.currentController,
                  obscureText: true,
                  validator:
                      (value) =>
                  changePasswordController.utils.isValidPassword(
                    value ?? '',
                  )
                      ? null
                      : S.current.error_password_title,
                  keyboardType: TextInputType.emailAddress,
                ),
                Gap(20),
                CommonTextField(
                  hintText: S.current.enter_new_password,
                  labelText: S.current.new_password,
                  controller: changePasswordController.newController,
                  obscureText: true,
                  validator:
                      (value) =>
                  changePasswordController.utils.isValidPassword(
                    value ?? '',
                  )
                      ? null
                      : S.current.error_password_title,
                  keyboardType: TextInputType.emailAddress,
                ),
                Gap(20),
                CommonTextField(
                  hintText: S.current.enter_retype_new_password,
                  labelText: S.current.retype_new_password,
                  controller: changePasswordController.reeTypeController,
                  keyboardType: TextInputType.text,

                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.confirm_password_required;
                    }
                    if (value !=
                        changePasswordController.reeTypeController.text) {
                      return S.current.passwords_do_not_match;
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
