import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/news/news_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/app_bar.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class NewsDetailsView extends StatefulWidget {
  final int? newsId;
  const NewsDetailsView({super.key, required this.newsId});

  @override
  State<NewsDetailsView> createState() => _NewsDetailsViewState();
}

class _NewsDetailsViewState extends State<NewsDetailsView> {
  final NewsController newsController = Get.put(NewsController());

  @override
  void initState() {
    newsController.getNewsDetails(widget.newsId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonText.regular(
          S.current.details,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      body: Obx(() {
        return newsController.isNewsDetail.value
            ? Center(child: CircularProgressIndicator())
            : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(16),

                    // Container(
                    //   // height: 200,
                    //   width: double.infinity,
                    //   clipBehavior: Clip.hardEdge,
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(10),
                    //     color: context.colorScheme.primary,
                    //   ),
                    //   child: Image.network(
                    //     newsController.getNewsDetailModel.value.data?.image ?? "",
                    //     // fit: BoxFit.cover,
                    //     loadingBuilder: (context, child, loadingProgress) {
                    //       if (loadingProgress == null) return child;
                    //       return Center(
                    //         child: CircularProgressIndicator(
                    //           value:
                    //           loadingProgress.expectedTotalBytes != null
                    //               ? loadingProgress
                    //               .cumulativeBytesLoaded /
                    //               loadingProgress
                    //                   .expectedTotalBytes!
                    //               : null,
                    //         ),
                    //       );
                    //     },
                    //     errorBuilder: (context, error, stackTrace) {
                    //       return Image.network(
                    //         'https://static.thenounproject.com/png/1077596-200.png', // Your default image path
                    //         fit: BoxFit.fill,
                    //       );
                    //     },
                    //   ),
                    // ),

                    Container(
                      width: double.infinity,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: context.colorScheme.primary,
                      ),
                      child: AspectRatio(
                        aspectRatio: 768 / 512, // image actual ratio
                        child: Image.network(
                          newsController.getNewsDetailModel.value.data?.image ?? "",
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.image_not_supported,
                              size: 50,
                            );
                          },
                        ),
                      ),
                    ),
                    Gap(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonText.regular(
                          newsController.getNewsDetailModel.value.data?.date ?? "",
                          size: 10,
                          color: context.colorScheme.onInverseSurface,
                        ),
                        CommonText.regular(
                          "${S.current.by} : ${newsController.getNewsDetailModel.value.data?.createdBy}",
                          size: 10,
                          color: context.colorScheme.onInverseSurface,
                        ),
                      ],
                    ),
                    Gap(15),
                    CommonText.semiBold(
                      newsController.getNewsDetailModel.value.data?.title??"",
                      size: 14,
                    ),
                    Gap(13),
                    CommonText.regular(
                      newsController.getNewsDetailModel.value.data?.content??"",
                      size: 12,
                      color: context.colorScheme.onInverseSurface,
                    ),
                    Gap(30),
                    // CommonText.semiBold(
                    //   "Why Choosing the Right Pet Store and Groomer is Important",
                    //   size: 12,
                    //   color: context.colorScheme.onInverseSurface,
                    // ),
                    // Gap(8),
                    // CommonText.regular(
                    //   "Your pet deserves the best, and that starts with finding the right pet stores and groomers. Quality pet stores provide essential products, while expert groomers ensure your pet looks and feels their best. Here are some key factors to consider:",
                    //   size: 12,
                    //   color: context.colorScheme.onInverseSurface,
                    // ),
                  ],
                ),
              ),
            );
      }),
    );
  }
}
