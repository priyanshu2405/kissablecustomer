import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kissable_userapp/controller/agreement_waiver_view/agreement_waiver_view_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:signature/signature.dart';

class AgreementWaiverView extends StatefulWidget {
  final int bookingId;
  final int hostId;
  final String totalPrice;
  final String tipAmount;

  const AgreementWaiverView({super.key, required this.bookingId, required this.hostId, required this.totalPrice, required this.tipAmount});

  @override
  State<AgreementWaiverView> createState() => _AgreementWaiverViewState();
}

class _AgreementWaiverViewState extends State<AgreementWaiverView> {
  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );


  final AgreementWaiverViewController controller = Get.put(
    AgreementWaiverViewController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          // "Agreement to waiver",
          S.current.agreement_to_waiver,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      bottomNavigationBar: Obx(() {
        return BottomPersistenceButton(
          isLoading: controller.isStoreAgreement.value,
         /* onPressed: () {
            // stripePaymentService.buyNow(context, "100");
            debugPrint("bookingId : ${widget.bookingId}");
            controller.storeAgreement(context, widget.bookingId,widget.hostId, widget.totalPrice);
          },*/
          onPressed: () {
            final form = controller.formKey.currentState;
            if (form != null && form.validate()) {


              if (!controller.isCheck.value) {
                // Show error message if checkbox is not selected
                Get.snackbar(
                  S.current.error, // Use your localization key or fallback
                  S.current.read_accept_information, // Use your localization key or fallback
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                  duration: Duration(seconds: 3),
                  margin: EdgeInsets.all(5),
                  borderRadius: 8,
                  isDismissible: true,
                  dismissDirection: DismissDirection.horizontal,
                );
                return; // Exit early if checkbox is not checked
              }
              debugPrint("bookingId : ${widget.bookingId}");
              controller.storeAgreement(context, widget.bookingId,widget.hostId, widget.totalPrice,tipAmount: widget.tipAmount);
            }
          },
          label: S.current.i_agree.toUpperCase(),
        );
      }),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17.0),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(21),
                CommonTextField(
                  hintText: S.current.enter_your_name,
                  labelText: S.current.your_name,
                  controller: controller.nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_your_name;
                    }
                    return null;
                  },
                ),
                Gap(18),
                CommonTextField(
                  hintText: S.current.enter_city_town,
                  labelText: S.current.city_town,
                  controller: controller.cityTownController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_city_town;
                    }
                    return null;
                  },
                ),
                Gap(18),
                CommonTextField(
                  hintText: S.current.enter_phone_number,
                  // keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  labelText: S.current.phone_number,
                  controller: controller.phoneController,
                  maxLength: 10,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_phone_number;
                    }
                    return null;
                  },
                ),
                /*Gap(18),
                CommonTextField(
                  hintText: S.current.enter_pet_name,
                  labelText: S.current.pet_name,
                  controller: controller.petNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_pet_name;
                    }
                    return null;
                  },
                ),
                Gap(18),
                CommonTextField(
                  hintText: S.current.enter_age,
                  // keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  maxLength: 2,
                  labelText: S.current.age,
                  controller: controller.ageController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_age;
                    }
                    return null;
                  },
                ),
                Gap(18),
                CommonTextField(
                  hintText: S.current.enter_breed,
                  labelText: S.current.breed,
                  controller: controller.breedController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_breed;
                    }
                    return null;
                  },
                ),
                Gap(18),
                CommonTextField(
                  // hintText: "Enter here",
                  hintText: S.current.enter_here,
                  labelText: S.current.any_health_issues,
                  controller: controller.healthIssuesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.enter_here;
                    }
                    return null;
                  },
                ),*/
                Gap(18),
                CommonTextField(
                  hintText: S.current.enter_email_tile,
                  labelText: S.current.email_label,
                  keyboardType: TextInputType.emailAddress,
                  controller: controller.emailController,
                //   validator: (value) {
                //   if (value == null || value.isEmpty) {
                //     return S.current.enter_email_tile;
                //   }
                //   return null;
                // },
                  validator:
                      (value) =>
                  controller.utils.isValidEmail(value ?? '')
                      ? null
                      : S.current.please_enter_correct_email,
                ),
                Gap(31),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() {
                      return Checkbox(
                        activeColor: context.colorScheme.onSurface,
                        checkColor: context.colorScheme.surface,
                        side: BorderSide(
                          color: context.colorScheme.onSurface,
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                        value: controller.isCheck.value,
                        onChanged: (value) {
                          controller.isCheck.value = !controller.isCheck.value;
                          setState(() {});
                        },
                      );
                    }),
                    Gap(9),
                    Flexible(
                      child: CommonText.regular(
                        S.current.read_understand_info,
                        size: 14,
                      ),
                    ),
                  ],
                ),
                Gap(22),
                // CommonText.regular(
                //   "${S.current.date} :   Aug 11, 2025",
                //   size: 14,
                //   color: context.colorScheme.inversePrimary,
                // ),
                CommonText.regular(
                  "${S.current.date} : ${DateFormat('MMM dd, yyyy').format(DateTime.now())}",
                  size: 14,
                  color: context.colorScheme.inversePrimary,
                ),
                Gap(24),
                CommonText.medium(
                  S.current.sign_digital_signature,
                  size: 14,
                  color: context.colorScheme.inversePrimary,
                ),
                Gap(9),
                InkWell(
                  onTap: () {
                    _signatureController.clear();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: context.colorScheme.primary,
                    ),
                    child: CommonText.regular(
                      S.current.clear,
                      color: context.colorScheme.surface,
                      size: 10,
                    ),
                  ),
                ),
                Gap(10),
                Container(
                  height: 142,
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    border: Border.all(
                      color: context.colorScheme.onInverseSurface,
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      /*Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.all(4),
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: context.colorScheme.surface,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromRGBO(0, 0, 0, 0.25),
                                    blurRadius: 4,
                                    spreadRadius: 0,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: SvgImageFromAsset(AppIcons.penIcon),
                              ),
                            ),

                          ],
                        ),
                      ),*/
                      Expanded(
                        child: Signature(
                          controller: _signatureController,
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(17),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        //  Navigator.push(context, MaterialPageRoute(builder: (_) => BookingDetailsView()));
                      },
                      child: Container(
                        height: 30,
                        padding: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: context.colorScheme.primary,
                            width: 1,
                          ),
                          color: context.colorScheme.surface,
                        ),
                        child: CommonText.medium(
                          S.current.cancel,
                          size: 12,
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ),
                    Gap(12),
                    Obx(() {
                      return InkWell(
                        onTap: controller.isUploading.value
                            ? null
                            : _uploadAsBase64,
                        child: Container(
                          height: 30,
                          padding: EdgeInsets.symmetric(horizontal: 18,
                              vertical: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: context.colorScheme.primary,
                          ),
                          child: Center(
                            child: controller.isUploading.value?Center(child: CircularProgressIndicator(color: context.colorScheme.secondary,)):CommonText.medium(
                              S.current.apply,
                              size: 12,
                              color: context.colorScheme.surface,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Future<void> _uploadAsBase64() async {
    if (_signatureController.isEmpty) {
      _showErrorDialog(S.current.please_draw_signature_first);
      return;
    }

    setState(() => controller.isUploading.value = true);

    try {
      // Export exactly what was drawn
      Uint8List? signatureBytes = await _signatureController.toPngBytes();

      if (signatureBytes == null || signatureBytes.isEmpty) {
        _showErrorDialog(S.current.failed_to_generate_signature_image);
        return;
      }

      final image = await decodeImageFromList(signatureBytes);
      debugPrint("Captured Signature Size: ${image.width}x${image.height}");

      if (signatureBytes.length > 5 * 1024 * 1024) {
        _showErrorDialog(S.current.signature_image_too_large);
        return;
      }

      String base64Signature = base64Encode(signatureBytes);
      controller.signatureUrl = 'data:image/png;base64,$base64Signature';

      Map<String, dynamic> payload = {
        'signature': controller.signatureUrl,
        'timestamp': DateTime
            .now()
            .millisecondsSinceEpoch,
        'size': signatureBytes.length,
      };

      debugPrint('Payload size: ${payload
          .toString()
          .length} characters');
      debugPrint('Image size: ${signatureBytes.length} bytes');
      log('dataUrl: ${controller.signatureUrl}');
      Get.snackbar(
      S.current.successful,
        S.current.signature_uploaded_success_message,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Color(0xFFF45197),
        colorText: Colors.white,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(5),
        borderRadius: 8,
        isDismissible: true,
        dismissDirection: DismissDirection.horizontal,
      );


    } catch (e) {
      _showErrorDialog('${S.current.error}: ${e.toString()}');
    } finally {
      setState(() => controller.isUploading.value = false);
    }
  }


  void _showErrorDialog(String message) {
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              title:  Text(S.current.error),
              content: Text(message),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child:  Text(S.current.ok),
                ),
              ],
            ),
      );
    }
  }


}
