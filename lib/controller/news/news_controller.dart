import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable_userapp/model/news/news_detail_model.dart';
import 'package:kissable_userapp/model/news/news_model.dart';
import 'package:kissable_userapp/services/api_service.dart';

class NewsController extends GetxController {
  var isNews = false.obs;
  var isNewsDetail = false.obs;

  Rx<GetNewsModel> getNewsModel = GetNewsModel().obs;
  Rx<GetNewsDetailModel> getNewsDetailModel = GetNewsDetailModel().obs;

  Future<void> getNews() async {
    try {
      isNews.value = true;

      final response = await ApiService.post(endpoint: 'news', isShow: false, body: {});

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetNewsModel.fromJson(response);

      // Store the single GetPackageModel instance
      getNewsModel.value = data;
      debugPrint("length : ${getNewsModel.value.data?.length ?? ""}");
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isNews.value = false;
    }
  }

  Future<void> getNewsDetails(int? newsId) async {
    try {
      isNewsDetail.value = true;
      debugPrint("newsId : $newsId");
      final response = await ApiService.post(
        endpoint: 'news-detail',
        isShow: false,
        body: {
          "news_id" : newsId.toString(),
        },
      );

      // Convert the entire response to GetPackageModel (not each item)
      final data = GetNewsDetailModel.fromJson(response);

      // Store the single GetPackageModel instance
      getNewsDetailModel.value = data;
      debugPrint("id : ${getNewsDetailModel.value.data?.id ?? ""}");
    } catch (e) {
      debugPrint('Error fetching data: $e');
    } finally {
      isNewsDetail.value = false;
    }
  }
}
