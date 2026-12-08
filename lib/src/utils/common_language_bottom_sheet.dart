/*
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/logic/language_controller.dart';

class CommonLanguageBottomSheet extends StatelessWidget {
  CommonLanguageBottomSheet({super.key});
  final LanguageController change_password = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Use Obx to make the text reactive to language changes
          Text(
            S.current.selectLanguage,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('English'),
            trailing: Obx(() => change_password.currentLocale.value.languageCode == 'en'
                ? const Icon(Icons.check, color: Colors.green)
                : const SizedBox.shrink()),
            onTap: () async {
              change_password.changeLanguage(const Locale('en', 'US'));
              Get.back();
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Français'),
            trailing: Obx(() => change_password.currentLocale.value.languageCode == 'fr'
                ? const Icon(Icons.check, color: Colors.green)
                : const SizedBox.shrink()),
            onTap: () async {
              change_password.changeLanguage(const Locale('fr', 'FR'));
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}*/
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/src/logic/language_controller.dart';

class CommonLanguageBottomSheet extends StatelessWidget {
  const CommonLanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      builder: (controller) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.current.selectLanguage,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading:  Icon(Icons.language,color: context.colorScheme.primary),
                title: const Text('English'),
                trailing: controller.currentLocale.value.languageCode == 'en'
                    ?  Icon(Icons.check, color: context.colorScheme.primary)
                    : const SizedBox.shrink(),
                onTap: () async {
                  controller.changeLanguage(const Locale('en', 'US'));
                  Get.back();
                },
              ),
              ListTile(
                leading:  Icon(Icons.language,color: context.colorScheme.primary),
                title: const Text('Français'),
                trailing: controller.currentLocale.value.languageCode == 'fr'
                    ?  Icon(Icons.check, color: context.colorScheme.primary)
                    : const SizedBox.shrink(),
                onTap: () async {
                  controller.changeLanguage(const Locale('fr', 'FR'));
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}