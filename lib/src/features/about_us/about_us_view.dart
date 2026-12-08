import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/setting/setting_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class AboutUsView extends StatefulWidget {
  const AboutUsView({super.key});

  @override
  State<AboutUsView> createState() => _AboutUsViewState();
}

class _AboutUsViewState extends State<AboutUsView> {
  final SettingController controller = Get.put(SettingController());

  @override
  void initState() {
    controller.getAboutUs();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerView(),
      appBar: AppBar(
        //backIcon: false,
        title: CommonText.regular(
          S.current.about_us,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      body: Obx(() {
        return controller.isAboutUs.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ImageFromAsset(AppIcons.appLogo, height: 192),
                    Gap(10),
                    CommonText.regular(
                      controller.getAboutUsModel.value.data?.description??"",
                      maxLines: null, // allow full text
                      textAlign: TextAlign.justify, // optional: clean alignment
                      size: 12,
                      color: context.colorScheme.onInverseSurface,
                    ),
                    Gap(60),
                  ],
                ),
              ),
            );
      }),
    );
  }
}
