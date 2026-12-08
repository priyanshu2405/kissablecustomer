import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/setting/setting_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class TermsAndConditionView extends StatefulWidget {
  const TermsAndConditionView({super.key});

  @override
  State<TermsAndConditionView> createState() => _TermsAndConditionViewState();
}

class _TermsAndConditionViewState extends State<TermsAndConditionView> {
  final SettingController controller = Get.put(SettingController());

  @override
  void initState() {
    controller.getTermConditions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.terms_conditions,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      body: Obx(() {
        return  controller.isTermConditions.value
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
              controller.getTermConditionsModel.value.data?.description??"",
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
