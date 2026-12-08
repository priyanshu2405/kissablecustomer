import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/profile/my_profile_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final MyProfileController myProfileController = Get.put(MyProfileController());
  final AuthController authController = Get.put(AuthController());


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
      bottomNavigationBar: Obx(() {
        return BottomPersistenceButton(
          isLoading: myProfileController.isDeleteLoading.value,
          onPressed: () {
            // myProfileController.editProfile();
            _showDeleteConfirmDialog();
          },
          label: S.current.delete_account_button.toUpperCase(),
        ).paddingOnly(bottom: 20);
      }),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Obx(() {
          return myProfileController.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(31),
              ProfileItemView(
                title: S.current.name,
                icon: AppIcons.profile,
                value: myProfileController.profileData.value.data?.name??'',
              ),
              Divider(height: 60, thickness: 1, color: Colors.black12),
              ProfileItemView(
                title: S.current.email,
                icon: AppIcons.mail,
                value: myProfileController.profileData.value.data?.email??"",
              ),
              Divider(height: 60, thickness: 1, color: Colors.black12),
              if (myProfileController.profileData.value.data?.hasPhone ?? false) ...[
                ProfileItemView(
                  title: S.current.phone_number,
                  icon: AppIcons.call,
                  value: myProfileController.profileData.value.data!.displayPhone,
                ),
                Divider(height: 60, thickness: 1, color: Colors.black12),
              ],
            ],
          );
        }),
      ),
    );
  }

  void _showDeleteConfirmDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(S.current.confirm_delete),
        content: Text(S.current.delete_account_warning),
        actions: [
          PrimaryButton(
            onPressed: () async {
              Get.back();
            },
            label: S.current.no,
          ),

          SizedBox(height: 10),
          Obx(() {
            return PrimaryButton(
              isLoading: myProfileController.isDeleteLoading.value,
              onPressed: () {
                Get.back();
                myProfileController.deleteAccount();
                authController.logout();
              },
              label: S.current.yes,
            );
          }),
        ],
      ),
    );
  }
}

class ProfileItemView extends StatelessWidget {
  const ProfileItemView({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
  });

  final String icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgImageFromAsset(
          icon,
          height: 24,
          width: 24,
          color: context.colorScheme.onInverseSurface,
        ),
        Gap(12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText.regular(
                title,
                color: context.colorScheme.onInverseSurface,
                size: 14,
              ),
              Gap(4),
              CommonText.regular(
                value,
                color: context.colorScheme.inversePrimary,
                size: 14,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
