import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/packages/resources/src/images.dart';
import 'package:kissable_userapp/src/features/notification/notification_view.dart';
import 'package:kissable_userapp/src/features/settings/change_password/change_password_view.dart';
import 'package:kissable_userapp/src/features/settings/privacy_policy/privacy_policy_view.dart';
import 'package:kissable_userapp/src/features/settings/terms_and_condition/terms_and_condition_view.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/utils/common_language_bottom_sheet.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool isNotification = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerView(),
      appBar: AppBar(
        title: CommonText.regular(
          S.current.setting,
          color: context.colorScheme.surface,
          size: 16,
        ),
        // actions: [
        //   InkWell(
        //     onTap: () {
        //       Navigator.push(
        //         context,
        //         MaterialPageRoute(builder: (_) => NotificationView()),
        //       );
        //     },
        //     child: SvgImageFromAsset(AppIcons.notification),
        //   ),
        //   Gap(16),
        // ],
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(15),
            // Row(
            //   children: [
            //     Flexible(
            //       child: SettingsItemView(
            //         title: S.current.notification,
            //         icon: AppIcons.lock,
            //         onTap: () {},
            //       ),
            //     ),
            //     // Switch(
            //     //   value: isNotification,
            //     //   activeTrackColor: context.colorScheme.primary,
            //     //   trackOutlineColor: WidgetStatePropertyAll(
            //     //     context.colorScheme.surface,
            //     //   ),
            //     //   thumbColor: WidgetStatePropertyAll(
            //     //     context.colorScheme.surface,
            //     //   ),
            //     //
            //     //   onChanged: (value) {
            //     //     setState(() {
            //     //       isNotification = !isNotification;
            //     //     });
            //     //   },
            //     // ),
            //   ],
            // ),
            // Divider(
            //   color: context.colorScheme.onPrimaryContainer,
            //   thickness: 1,
            // ),

            Obx(() {
              final auth = Get.find<AuthController>();
              if (!auth.isLoggedIn.value) return const SizedBox.shrink();
              return Column(
                children: [
                  SettingsItemView(
                    title: S.current.change_password,
                    icon: AppIcons.lock,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ChangePasswordView()),
                      );
                    },
                  ),
                  Divider(
                    color: context.colorScheme.onPrimaryContainer,
                    thickness: 1,
                  ),
                ],
              );
            }),
            SettingsItemView(
              title: S.current.privacy_policy,
              icon: AppIcons.privacyPolicy,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PrivacyPolicyView()),
                );
              },
            ),
            Divider(
              color: context.colorScheme.onPrimaryContainer,
              thickness: 1,
            ),
            SettingsItemView(
              title: S.current.terms_conditions,
              icon: AppIcons.termsCondition,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TermsAndConditionView()),
                );
              },
            ),
            Divider(
              color: context.colorScheme.onPrimaryContainer,
              thickness: 1,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Image.asset(
                AppImages.languageImages,
                height: 20,
                width: 20,
              ),
              title: CommonText.regular(
                S.current.selectLanguage,
                size: 14,
                color: context.colorScheme.onInverseSurface,
              ),
              onTap: () {
                _showLanguageBottomSheet(context);
              },
            ),
            // SettingsItemView(title: S.current.selectLanguage, icon: AppIcons.languageIcon, onTap: () {
            //   _showLanguageBottomSheet(context);
            // }),
            Divider(
              color: context.colorScheme.onPrimaryContainer,
              thickness: 1,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext bottomSheetContext) {
        return CommonLanguageBottomSheet();
      },
    );
  }
}

class SettingsItemView extends StatelessWidget {
  const SettingsItemView({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: SvgImageFromAsset(icon),
        title: CommonText.regular(
          title,
          size: 14,
          color: context.colorScheme.onInverseSurface,
        ),
        onTap: onTap,
      ),
    );
  }
}
