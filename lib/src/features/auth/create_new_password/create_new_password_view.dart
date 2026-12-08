import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class CreateNewPasswordView extends StatelessWidget {
  const CreateNewPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomPersistenceButton(
        onPressed: () {
          // context.navigator.pop();
          // context.navigator.pop();
        },
        label: S.current.reset_password.toUpperCase(),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(context.topPadding + 24),
            CommonText.semiBold(
              // "Create new password".toUpperCase(),
              S.current.create_new_password.toUpperCase(),
              size: 24,
              color: context.colorScheme.primary,
            ),
            Gap(12),
            CommonText.regular(
              // "Your new password must be unique from those previously used.",
              S.current.password_unique_message,
              size: 14,
              // color: context.colorScheme.primary,
            ),
            Gap(15),
            CommonTextField(hintText: S.current.new_password),
            Gap(24),
            CommonTextField(hintText: S.current.confirm_password),
          ],
        ),
      ),
    );
  }
}
