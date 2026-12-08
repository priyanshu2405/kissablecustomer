import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/model/about_us/about_us_model.dart';
import 'package:kissable_userapp/model/privacy_policy/privacy_policy_model.dart';
import 'package:kissable_userapp/model/term_conditions/term_conditions_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class SettingController extends GetxController {
  var isAboutUs = false.obs;
  var isTermConditions = false.obs;
  var isPrivacyPolicy = false.obs;
  Rx<GetAboutUsModel> getAboutUsModel = GetAboutUsModel().obs;
  Rx<GetTermConditionsModel> getTermConditionsModel = GetTermConditionsModel().obs;
  Rx<GetPrivacyPolicyModel> getPrivacyPolicyModel = GetPrivacyPolicyModel().obs;
  Future<void> getAboutUs() async {
    try {
      isAboutUs.value = true;

      final response = await ApiService.post(endpoint: 'about-us', isShow: false,body: {});

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetAboutUsModel.fromJson(response);

      // Store the single GetPackageModel instance
      getAboutUsModel.value = data;
      debugPrint("description : ${getAboutUsModel.value.data?.description??""}");


    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isAboutUs.value = false;
    }
  }



  Future<void> getTermConditions() async {
    try {
      isTermConditions.value = true;

      final response = await ApiService.post(endpoint: 'term-conditions', isShow: false, body: {});

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetTermConditionsModel.fromJson(response);

      // Store the single GetPackageModel instance
      getTermConditionsModel.value = data;
      debugPrint("description : ${getTermConditionsModel.value.data?.description??""}");


    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isTermConditions.value = false;
    }
  }

  Future<void> getPrivacyPolicy() async {
    try {
      isPrivacyPolicy.value = true;

      final response = await ApiService.post(endpoint: 'privacy-policy', isShow: false, body: {});

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetPrivacyPolicyModel.fromJson(response);

      // Store the single GetPackageModel instance
      getPrivacyPolicyModel.value = data;
      debugPrint("description : ${getPrivacyPolicyModel.value.data?.description??""}");


    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isPrivacyPolicy.value = false;
    }
  }


}
