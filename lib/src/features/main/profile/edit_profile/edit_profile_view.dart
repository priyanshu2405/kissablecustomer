import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/profile/my_profile_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final MyProfileController myProfileController = Get.put(
      MyProfileController());

  @override
  void initState() {
    // myProfileController.getProfile();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      myProfileController.getProfile();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.edit_profile,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: Obx(() {
        return BottomPersistenceButton(
          isLoading: myProfileController.isEditProfile.value,
          onPressed: () {
            myProfileController.editProfile();
          },
          label: S.current.save.toUpperCase(),
        );
      }),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(19),
            Row(
              children: [
                SvgImageFromAsset(
                  AppIcons.profile,
                  height: 24,
                  width: 24,
                  color: context.colorScheme.onInverseSurface,
                ),
                Gap(14),
                CommonText.regular(
                  S.current.name,
                  color: context.colorScheme.onInverseSurface,
                  size: 14,
                ),
              ],
            ),
            Gap(13),
            CommonTextField(controller: myProfileController.nameCtrl),
            Gap(20),
            Row(
              children: [
                SvgImageFromAsset(
                  AppIcons.mail,
                  height: 24,
                  width: 24,
                  color: context.colorScheme.onInverseSurface,
                ),
                Gap(14),
                CommonText.regular(
                  S.current.email,
                  color: context.colorScheme.onInverseSurface,
                  size: 14,
                ),
              ],
            ),
            Gap(13),
            CommonTextField(
              controller: myProfileController.emailCtrl, readOnly: true,),
            Obx(() {
              if (!(myProfileController.profileData.value.data?.hasPhone ?? false)) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(20),
                  Row(
                    children: [
                      SvgImageFromAsset(
                        AppIcons.call,
                        height: 24,
                        width: 24,
                        color: context.colorScheme.onInverseSurface,
                      ),
                      Gap(14),
                      CommonText.regular(
                        S.current.phone_number,
                        color: context.colorScheme.onInverseSurface,
                        size: 14,
                      ),
                    ],
                  ),
                  Gap(13),
                  CommonTextField(
                    controller: myProfileController.phoneCtrl, readOnly: true,),
                  Gap(35),
                  Divider(thickness: 1, color: Colors.black12),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
