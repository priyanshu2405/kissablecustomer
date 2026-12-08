import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/contact_us/contact_us_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class ContactUsView extends StatefulWidget {
  const ContactUsView({super.key});

  @override
  State<ContactUsView> createState() => _ContactUsViewState();
}

class _ContactUsViewState extends State<ContactUsView> {
  final ContactUsController contactUsController = Get.put(
    ContactUsController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerView(),
      appBar: AppBar(
        //backIcon: false,
        title: CommonText.regular(
          S.current.contact_us,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: Obx(() {
        return BottomPersistenceButton(
          isLoading: contactUsController.isLoading.value,
          onPressed: () {
            final form = contactUsController.formKey.currentState;
            if (form != null && form.validate()) {
              contactUsController.contactUs();
            }
          },
          label: S.current.submit.toUpperCase(),
        );
      }),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: contactUsController.formKey,
            child: Column(
              children: [
                Gap(21),
                CommonTextField(
                  hintText: S.current.enter_full_name,
                  labelText: S.current.full_name,
                  controller: contactUsController.fullNameController,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_full_name;
                    }
                    return null;
                  },
                ),
                Gap(20),
                CommonTextField(
                  hintText: S.current.enter_email_tile,
                  labelText: S.current.email,
                  controller: contactUsController.emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator:
                      (value) =>
                  contactUsController.utils.isValidEmail(value ?? '')
                      ? null
                      : S.current.please_enter_correct_email,
                ),
                Gap(20),
                CommonTextField(
                  hintText: S.current.enter_mobile,
                  labelText: S.current.mobile,
                  controller: contactUsController.phoneController,
                  maxLength: 10,
                  keyboardType: TextInputType.phone,
                  validator:
                      (value) =>
                  contactUsController.utils.isValidMobile(value ?? '')
                      ? null
                      : S.current.enter_phone_number,
                ),
                Gap(20),
                CommonTextField(
                  hintText: S.current.enter_message,
                  labelText: S.current.message,
                  maxLines: 4,
                  controller: contactUsController.messageController,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_message;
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
