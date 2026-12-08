import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/setting/setting_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class PrivacyPolicyView extends StatefulWidget {
  const PrivacyPolicyView({super.key});

  @override
  State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
}

class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
  final SettingController controller = Get.put(SettingController());

  @override
  void initState() {
    controller.getPrivacyPolicy();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.privacy_policy,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      body: Obx(() {
        return controller.isPrivacyPolicy.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 18.0,
                  right: 18.0,
                  top: 19,
                  bottom: context.bottomPadding,
                ),
                child: CommonText.regular(
                  controller.getPrivacyPolicyModel.value.data?.description??"",
                  maxLines: null, // allow full text
                  textAlign: TextAlign.justify, // optional: clean alignment
                  size: 12,
                  color: context.colorScheme.onInverseSurface,
                ),
              ),
            );
      }),
    );
  }
}
