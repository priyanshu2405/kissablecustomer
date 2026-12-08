import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/controller/news/news_controller.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/main/news/news_details/news_details_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  final NewsController newsController = Get.put(NewsController());

  @override
  void initState() {
    newsController.getNews();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         drawer: DrawerView(),
      appBar: AppBar(
        //backIcon: false,
        title: CommonText.regular(
          S.current.news,
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      body: Obx(() {
        return newsController.isNews.value
            ? Center(child: CircularProgressIndicator())
            : ListView.separated(
              itemCount:  newsController.getNewsModel.value.data?.length??0,
              itemBuilder: (context, index) {
                final isLastItem = index == (newsController.getNewsModel.value.data?.length ?? 0) - 1;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: InkWell(
                    onTap: () {
                     Get.to(()=>NewsDetailsView(newsId: newsController.getNewsModel.value.data?[index].id));
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(16),

                        // Container(
                        //   height: 160,
                        //   width: double.infinity,
                        //   clipBehavior: Clip.hardEdge,
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(10),
                        //     color: context.colorScheme.primary,
                        //   ),
                        //   child: Image.network(
                        //     newsController.getNewsModel.value.data?[index].image ?? "",
                        //     fit: BoxFit.fill,
                        //     loadingBuilder: (context, child, loadingProgress) {
                        //       if (loadingProgress == null) return child;
                        //       return Center(
                        //         child: CircularProgressIndicator(
                        //           value:
                        //               loadingProgress.expectedTotalBytes != null
                        //                   ? loadingProgress
                        //                           .cumulativeBytesLoaded /
                        //                       loadingProgress
                        //                           .expectedTotalBytes!
                        //                   : null,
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
                              newsController.getNewsModel.value.data?[index].image ?? "",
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
                              newsController.getNewsModel.value.data?[index].date??"",
                              size: 10,
                              color: context.colorScheme.onInverseSurface,
                            ),
                            CommonText.regular(
                              "${S.current.by} : ${newsController.getNewsModel.value.data?[index].createdBy}",
                              size: 10,
                              color: context.colorScheme.onInverseSurface,
                            ),
                          ],
                        ),
                        Gap(9),
                        CommonText.medium(
                          newsController.getNewsModel.value.data?[index].title??"",
                          size: 12,
                        ),
                        Gap(10),
                        if (isLastItem) Gap(20),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, _) {
                return Divider(
                  height: 24,
                  color: context.colorScheme.secondary,
                  thickness: 6,
                );
              },
            );
      }),
    );
  }
}
