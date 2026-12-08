import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/checkout/checkout_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/common_text_field.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class CheckoutScreen extends StatefulWidget {
  final dynamic discount;
  final String amount;
  final String? couponName;

  const CheckoutScreen({super.key, this.discount, required this.amount,  this.couponName});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CheckoutController checkoutController = Get.put(CheckoutController());


  @override
  void initState() {
    super.initState();
    checkoutController.getProfile();
  }



  void copyBillingToShipping() {
    checkoutController.shippingFullNameController.text = checkoutController.fullNameController.text;
    checkoutController.shippingAddressController.text = checkoutController.addressController.text;
    checkoutController.shippingStreetAddressController.text = checkoutController.streetAddressController.text;
    checkoutController.shippingApartmentController.text = checkoutController.apartmentController.text;
    checkoutController.shippingCityController.text = checkoutController.cityController.text;
    checkoutController.shippingStateController.text = checkoutController.stateController.text;
    checkoutController.shippingPostcodeController.text = checkoutController.postcodeController.text;
    checkoutController.shippingEmailController.text = checkoutController.emailController.text;
    checkoutController.shippingPhoneController.text = checkoutController.phoneController.text;
  }

  // Method to clear shipping details
  void clearShippingDetails() {
    checkoutController.shippingFullNameController.clear();
    checkoutController.shippingAddressController.clear();
    checkoutController.shippingStreetAddressController.clear();
    checkoutController.shippingApartmentController.clear();
    checkoutController.shippingCityController.clear();
    checkoutController.shippingStateController.clear();
    checkoutController.shippingPostcodeController.clear();
    checkoutController.shippingEmailController.clear();
    checkoutController.shippingPhoneController.clear();



  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: context.colorScheme.secondary,
      appBar: CommonAppBar(
        titleText: S.current.checkout,
        backIcon: true,
        elevation: 0,
      ),
      body: Form(
        key: checkoutController.formKey,
        child: Obx(() {
          debugPrint("fullNameController : ${checkoutController.fullNameController.text}");
          return checkoutController.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gap(10),
                    // CommonText.regular(
                    //   'Enter your coupon code if you have one.',
                    //   size: 14,
                    //   color: context.colorScheme.onSurface,
                    // ),
                    Gap(10),
                    // Step 1 - Billing Details
                    CommonText.medium(
                      S.current.step_1,
                      size: 14,
                      color: context.colorScheme.primary,
                    ),
                    Gap(8),
                    CommonText.semiBold(
                      S.current.billing_details,
                      size: 16,
                      color: context.colorScheme.onSurface,
                    ),
                    Gap(20),

                    CommonTextField(
                      hintText: '',
                      labelText: S.current.full_name,
                      controller: checkoutController.fullNameController,
                      eCommerce: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_full_name;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: '',
                      labelText: S.current.address,
                      controller: checkoutController.addressController,
                      eCommerce: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_address;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: S.current.select_street,
                      labelText: S.current.street_address,
                      eCommerce: true,
                      controller: checkoutController.streetAddressController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_street_address;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: '',
                      eCommerce: true,
                      labelText: S.current.apartment_optional,
                      controller: checkoutController.apartmentController,
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: S.current.select_country,
                      labelText: S.current.city,
                      eCommerce: true,
                      controller: checkoutController.cityController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_city;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: '',
                      eCommerce: true,
                      labelText: S.current.state,
                      controller: checkoutController.stateController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_state;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: '',
                      labelText: S.current.postcode_zip,
                      controller: checkoutController.postcodeController,
                      eCommerce: true,
                      // keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_postcode;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: '',
                      labelText: S.current.email_address,
                      eCommerce: true,
                      controller: checkoutController.emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_email;
                        }
                        if (!value.contains('@')) {
                          return S.current.email_valid_message;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    CommonTextField(
                      hintText: '',
                      labelText: S.current.phone,
                      eCommerce: true,
                      controller: checkoutController.phoneController,
                      // keyboardType: TextInputType.phone,
                      maxLength: 10,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.please_enter_phone;
                        }
                        return null;
                      },
                    ),
                    Gap(25),

                    // Save Information Checkbox
                    // Obx(() {
                    //   return Row(
                    //     crossAxisAlignment: CrossAxisAlignment.center,
                    //     children: [
                    //       SizedBox(
                    //         width: 24,
                    //         height: 24,
                    //         child: Checkbox(
                    //           value: checkoutController.saveInformation.value,
                    //           onChanged: (value) {
                    //             setState(() {
                    //               checkoutController.saveInformation.value =
                    //                   value ?? false;
                    //             });
                    //           },
                    //           activeColor: context.colorScheme.primary,
                    //           checkColor: context.colorScheme.secondary,
                    //           shape: RoundedRectangleBorder(
                    //             borderRadius: BorderRadius.circular(4),
                    //           ),
                    //         ),
                    //       ),
                    //       Gap(12),
                    //       Expanded(
                    //         child: CommonText.regular(
                    //           S.current.save_information,
                    //           size: 14,
                    //           color: context.colorScheme.onSurface,
                    //         ),
                    //       ),
                    //     ],
                    //   );
                    // }),
                    // Gap(24),
                    Obx(() {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value:
                                  checkoutController
                                      .isBillingSameAsShipping
                                      .value,
                              // onChanged: (value) {
                              //   checkoutController.isBillingSameAsShipping.value = value ?? false;
                              // },
                              onChanged: (value) {
                                checkoutController
                                    .isBillingSameAsShipping
                                    .value = value ?? false;

                                // Copy billing to shipping when checked
                                if (checkoutController
                                    .isBillingSameAsShipping
                                    .value) {
                                  copyBillingToShipping();
                                } else {
                                  // Optionally clear shipping when unchecked
                                  clearShippingDetails();
                                }
                              },
                              activeColor: context.colorScheme.primary,
                              checkColor: context.colorScheme.secondary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          Gap(12),
                          Expanded(
                            child: CommonText.regular(
                              S.current.billing_same_as_shipping,
                              size: 14,
                              color: context.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      );
                    }),
                    Gap(24),
                    shippingAddress(),
                    Gap(24),
                    // Additional Information
                    CommonText.regular(
                      S.current.additional_information,
                      size: 14,
                      color: context.colorScheme.onInverseSurface,
                    ),
                    Gap(12),

                    TextField(
                      controller: checkoutController.orderNotesController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: S.current.order_notes_optional,
                        hintStyle: TextStyle(
                          color: context.colorScheme.onInverseSurface,
                          fontSize: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: context.colorScheme.onInverseSurface,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: context.colorScheme.onInverseSurface,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: context.colorScheme.onInverseSurface,
                          ),
                        ),
                        // contentPadding: EdgeInsets.all(10),
                      ),
                    ),

                    Gap(24),
                    Obx(() {
                      return PrimaryButton(
                        isLoading: checkoutController.isStripeIntentApi.value,
                        onPressed: () {
                          if (checkoutController.formKey.currentState!
                              .validate()) {
                            debugPrint("amount : ${widget.amount}");
                            checkoutController.stripeIntentApi(
                              widget.discount,
                              widget.amount,
                              "${widget.couponName}"
                            );
                            // Get.to(() =>
                            //     SuccessfulScreen(
                            //       orderAmount: '\$200',
                            //       orderId: '#216551F5',
                            //       paymentType: 'Credit Card',
                            //       transactionTime: '03 Sept \'25 11:30 AM',
                            //       customerName: 'Kevin Zegers',));
                          }
                        },
                        label: S.current.save_and_continue,
                        fontSize: 16,
                      );
                    }),
                    Gap(20),
                  ],
                ),
              );
        }),
      ),
    );
  }

  Widget shippingAddress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText.semiBold(
          S.current.shipping_address,
          size: 16,
          color: context.colorScheme.onSurface,
        ),
        Gap(20),

        CommonTextField(
          hintText: '',
          labelText: S.current.full_name,
          controller: checkoutController.shippingFullNameController,
          eCommerce: true,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_full_name;
          //   }
          //   return null;
          // },
        ),
        Gap(25),

        CommonTextField(
          hintText: '',
          labelText: S.current.address,
          controller: checkoutController.shippingAddressController,
          eCommerce: true,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_address;
          //   }
          //   return null;
          // },
        ),
        Gap(25),

        CommonTextField(
          hintText: S.current.select_street,
          labelText: S.current.street_address,
          eCommerce: true,
          controller: checkoutController.shippingStreetAddressController,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_street_address;
          //   }
          //   return null;
          // },
        ),
        Gap(25),

        CommonTextField(
          hintText: '',
          eCommerce: true,
          labelText: S.current.apartment_optional,
          controller: checkoutController.shippingApartmentController,
        ),
        Gap(25),

        CommonTextField(
          hintText: S.current.select_country,
          labelText: S.current.city,
          eCommerce: true,
          controller: checkoutController.shippingCityController,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_city;
          //   }
          //   return null;
          // },
        ),
        Gap(25),

        CommonTextField(
          hintText: '',
          eCommerce: true,
          labelText: S.current.state,
          controller: checkoutController.shippingStateController,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_state;
          //   }
          //   return null;
          // },
        ),
        Gap(25),

        CommonTextField(
          hintText: '',
          labelText: S.current.postcode_zip,
          controller: checkoutController.shippingPostcodeController,
          eCommerce: true,
          // keyboardType: TextInputType.number,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_postcode;
          //   }
          //   return null;
          // },
        ),
        Gap(25),

        CommonTextField(
          hintText: '',
          labelText: S.current.email_address,
          eCommerce: true,
          controller: checkoutController.shippingEmailController,
          keyboardType: TextInputType.emailAddress,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_email;
          //   }
          //   if (!value.contains('@')) {
          //     return S.current.email_valid_message;
          //   }
          //   return null;
          // },
        ),
        Gap(25),

        CommonTextField(
          hintText: '',
          labelText: S.current.phone,
          eCommerce: true,
          controller: checkoutController.shippingPhoneController,
          // keyboardType: TextInputType.phone,
          maxLength: 10,
          // validator: (value) {
          //   if (value == null || value.isEmpty) {
          //     return S.current.please_enter_phone;
          //   }
          //   return null;
          // },
        ),
        Gap(25),
      ],
    );
  }
}
