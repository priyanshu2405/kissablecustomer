import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/subscription_packages/subscription_packages_controller.dart';
import 'package:kissable_userapp/app_e_commerce/model/packages_model.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:shimmer/shimmer.dart';

// class SubscriptionPackagesScreen extends StatefulWidget {
//   const SubscriptionPackagesScreen({super.key});
//
//   @override
//   State<SubscriptionPackagesScreen> createState() =>
//       _SubscriptionPackagesScreenState();
// }
//
// class _SubscriptionPackagesScreenState
//     extends State<SubscriptionPackagesScreen> {
//   final SubscriptionPackagesController controller = Get.put(
//       SubscriptionPackagesController());
//
//   @override
//   void initState() {
//     controller.getPackagesAll();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.colorScheme.primary,
//       appBar: CommonAppBar(
//         backIcon: false,
//         elevation: 0,
//         leading: Icon(Icons.menu),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText.medium(
//                   // "Choose your preferred city",
//                   S.current.subscription_package,
//                   size: 18,
//                   color: context.colorScheme.secondary,
//                 ),
//                 Gap(15),
//
//                 Obx(() {
//                   return SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       children: List.generate(
//                         controller.getPackagesAllModel.value.data?.length ?? 0, (
//                           index) {
//                         return Padding(
//                           padding: const EdgeInsets.only(right: 10.0),
//                           child: _buildToggleButton(
//                             controller.getPackagesAllModel.value.data?[index]
//                                 .type ?? "",
//                             controller.selectedTypeIndex.value,
//                                 () {
//                               controller.selectedTypeIndex.value = index;
//                               controller.getPackages(controller.getPackagesAllModel.value.data?[index].id??0);
//                             },
//                             index,
//                           ),
//                         );
//                       },),
//                     ),
//                   );
//                 })
//
//               ],
//             ),
//           ),
//           Gap(30),
//           Expanded(
//             child: controller.packages.isNotEmpty
//                 ? CarouselSlider.builder(
//               itemCount: controller.packages.length,
//               itemBuilder: (context, index, realIndex) {
//                 final package = controller.packages[index];
//                 return _buildSubscriptionCard(context, package);
//               },
//               options: CarouselOptions(
//                 height: double.infinity,
//                 viewportFraction: 0.99,
//                 enlargeCenterPage: true,
//                 autoPlay: true,
//                 enableInfiniteScroll: false,
//                 scrollPhysics: const BouncingScrollPhysics(),
//                 onPageChanged: (index, reason) {
//                   setState(() {
//                     controller.currentIndex = index;
//                   });
//                 },
//               ),
//             )
//                 : Center(
//               child: CircularProgressIndicator(
//                 color: context.colorScheme.secondary,
//               ),
//             ),
//           ),
//           const SizedBox(height: 30),
//         ],
//
//       ),
//     );
//   }
//
//   Widget _buildToggleButton(String text, int isSelected, VoidCallback onTap,
//       int index) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
//         decoration: BoxDecoration(
//           color: isSelected == index
//               ? context.colorScheme.secondary
//               : Colors.transparent,
//           border: Border.all(
//             color: context.colorScheme.secondary,
//             width: 2,
//           ),
//           borderRadius: BorderRadius.circular(25),
//         ),
//         child: CommonText.medium(
//           text,
//           size: 12,
//           color: isSelected == index
//               ? context.colorScheme.onSurface
//               : context.colorScheme.secondary,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSubscriptionCard(BuildContext context,
//       SubscriptionPackage package) {
//     return Container(
//       width: Get.width * 1,
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.12),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             Gap(20),
//             // Title
//             CommonText.bold(
//               package.name,
//               size: 30,
//               color: context.colorScheme.primary,
//             ),
//             const SizedBox(height: 24),
//
//             // Price
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8),
//                   child: CommonText.regular(
//                     '\$',
//                     size: 24,
//                     color: context.colorScheme.onInverseSurface,
//                   ),
//                 ),
//                 Gap(5),
//                 CommonText.semiBold(
//                   package.amount,
//                   size: 50,
//                   color: context.colorScheme.onInverseSurface,
//                 ),
//                 Gap(5),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 25),
//                   child: CommonText.regular(
//                     package.duration,
//                     size: 14,
//                     color: context.colorScheme.onSurface,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 32),
//
//             // Features
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: List.generate(
//                     package.features.length,
//                         (index) =>
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 16),
//                           child: _buildFeatureItem(package.features[index]),
//                         ),
//                   ),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             // Buy Now Button
//
//             PrimaryButton(
//               onPressed: () {
//                 Get.to(() => ProductsScreen());
//                 // Get.to(()=>ECommerceMainView(option: BottomNavigationOption1.myOrders));
//               },
//               label: S.current.buy_now,
//             ),
//             const SizedBox(height: 10),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildFeatureItem(String text) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(
//           Icons.check,
//           color: context.colorScheme.primary,
//           size: 24,
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: CommonText.medium(
//             text,
//             size: 14,
//             color: Colors.black87,
//           ),
//         ),
//       ],
//     );
//   }
// }


class SubscriptionPackagesScreen extends StatefulWidget {
  const SubscriptionPackagesScreen({super.key});

  @override
  State<SubscriptionPackagesScreen> createState() =>
      _SubscriptionPackagesScreenState();
}

class _SubscriptionPackagesScreenState
    extends State<SubscriptionPackagesScreen> {
  final SubscriptionPackagesController controller = Get.put(
      SubscriptionPackagesController());

  @override
  void initState() {
    controller.getPackagesAll().then((_) {
      // Fetch first package type after getting all types
      if (controller.getPackagesAllModel.value.data?.isNotEmpty ?? false) {
        controller.getPackages(controller.getPackagesAllModel.value.data?[0].id ?? 0);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.primary,
      appBar: AppBar(),
      drawer: DrawerView(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText.medium(
                  S.current.subscription_package,
                  size: 18,
                  color: context.colorScheme.secondary,
                ),
                Gap(15),
                Obx(() {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                        controller.getPackagesAllModel.value.data?.length ?? 0,
                            (index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 10.0),
                            child: _buildToggleButton(
                              controller.getPackagesAllModel.value.data?[index]
                                  .type ??
                                  "",
                              controller.selectedTypeIndex.value,
                                  () {
                                controller.selectedTypeIndex.value = index;
                                controller.getPackages(
                                    controller.getPackagesAllModel.value
                                        .data?[index].id ?? 0);
                              },
                              index,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                })
              ],
            ),
          ),
          Gap(30),
          Expanded(
            child: Obx(() {
              // Show shimmer while loading
              if (controller.isPackages.value) {
                return _buildShimmerCard(context);
              }

              // Show actual data when loaded
              if (controller.getPackagesModel.value.data?.isNotEmpty ?? false) {
                return CarouselSlider.builder(
                  itemCount: controller.getPackagesModel.value.data?.length ??
                      0,
                  itemBuilder: (context, index, realIndex) {
                    final package = controller.getPackagesModel.value
                        .data?[index];
                    if (package == null) return SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 30.0),
                      child: _buildSubscriptionCard(context, package),
                    );
                  },
                  options: CarouselOptions(
                    height: double.infinity,
                    viewportFraction: 0.99,
                    enlargeCenterPage: true,
                    autoPlay: true,
                    enableInfiniteScroll: false,
                    scrollPhysics: const BouncingScrollPhysics(),
                    onPageChanged: (index, reason) {
                      setState(() {
                        controller.currentIndex = index;
                      });
                    },
                  ),
                );
              }

              // Show empty state if no data
              return Center(
                child: CommonText.medium(
                  'No packages available',
                  size: 16,
                  color: context.colorScheme.secondary,
                ),
              );
            }),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildShimmerCard(BuildContext context) {
    return Container(
      width: Get.width * 1,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            children: [
              Gap(20),
              // Title shimmer
              Container(
                width: 200,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(height: 24),
              // Price shimmer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Gap(5),
                  Container(
                    width: 100,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  Gap(5),
                  Container(
                    width: 60,
                    height: 20,
                    margin: EdgeInsets.only(top: 25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Features shimmer
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: List.generate(
                      4,
                          (index) =>
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Container(
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Button shimmer
              Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleButton(String text, int isSelected, VoidCallback onTap,
      int index) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected == index
              ? context.colorScheme.secondary
              : Colors.transparent,
          border: Border.all(
            color: context.colorScheme.secondary,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: CommonText.medium(
          text,
          size: 12,
          color: isSelected == index
              ? context.colorScheme.onSurface
              : context.colorScheme.secondary,
        ),
      ),
    );
  }

  Widget _buildSubscriptionCard(BuildContext context, Packages package) {
    return Container(
      width: Get.width * 1,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Gap(20),
            // Title
            CommonText.bold(
              package.name ?? '',
              size: 30,
              color: context.colorScheme.primary,
            ),
            const SizedBox(height: 24),
            // Price
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Padding(
            //       padding: const EdgeInsets.only(top: 8),
            //       child: CommonText.regular(
            //         '\$',
            //         size: 24,
            //         color: context.colorScheme.onInverseSurface,
            //       ),
            //     ),
            //     Gap(5),
            //     CommonText.semiBold(
            //       package.amount?.toString() ?? '0',
            //       size: 50,
            //       color: context.colorScheme.onInverseSurface,
            //     ),
            //     Gap(5),
            //     Padding(
            //       padding: const EdgeInsets.only(top: 25),
            //       child: CommonText.regular(
            //         controller.selectedTypeIndex.value == 0
            //             ? "/Month"
            //             : "/Quarterly",
            //         size: 14,
            //         color: context.colorScheme.onSurface,
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: CommonText.regular(
                    '\$',
                    size: 24,
                    color: context.colorScheme.onInverseSurface,
                  ),
                ),
                Gap(5),

                Flexible( // <--- Added
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: CommonText.semiBold(
                      package.amount?.toString() ?? '0',
                      size: 45,
                      color: context.colorScheme.onInverseSurface,
                    ),
                  ),
                ),

                Gap(5),
                Padding(
                  padding: const EdgeInsets.only(top: 25),
                  child: CommonText.regular(
                    controller.selectedTypeIndex.value == 0 ? "/Month" : "/Quarterly",
                    size: 14,
                    color: context.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Features
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: List.generate(
                    package.features?.length ?? 0,
                        (index) =>
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _buildFeatureItem(
                              package.features?[index].text ?? ''),
                        ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Buy Now Button
            Row(
              children: [
                // Obx(() {
                //   return Expanded(
                //     child: PrimaryButton(
                //       isLoading: controller.isCancelPaymentApi.value,
                //       // onPressed: () {
                //       //   // Get.to(() => ProductsScreen());
                //       //   controller.paymentApi(package.id ?? 0);
                //       // },
                //       onPressed: () async {
                //         controller.cancelPaymentApi(package.id ?? 0);
                //       },
                //       label: S.current.cancel,
                //     ),
                //   );
                // }),
                Gap(10),
                Expanded(
                  child: Obx(() {
                    return PrimaryButton(
                      isLoading: controller.isPaymentApi.value || controller.isCancelPaymentApi.value,
                      // onPressed: () {
                      //   // Get.to(() => ProductsScreen());
                      //   controller.paymentApi(package.id ?? 0);
                      // },
                      onPressed: package.isStatus==1?() {
                        requireLogin(() async {
                          await controller.cancelPaymentApi(package.id ?? 0);
                          controller.getPackagesAll().then((_) {
                            if (controller.getPackagesAllModel.value.data?.isNotEmpty ?? false) {
                              controller.getPackages(controller.getPackagesAllModel.value.data?[0].id ?? 0);
                            }
                          });
                        });
                      }:() {
                        requireLogin(() async {
                          await controller.paymentApi(package.id ?? 0, context);
                        });
                      },
                      label: package.isStatus==1?S.current.cancel:S.current.buy_now,
                      // backgroundColor: package.isStatus==0?context.colorScheme.primary:Color(0xff989797),
                      backgroundColor: context.colorScheme.primary,
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check,
          color: context.colorScheme.primary,
          size: 24,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: CommonText.medium(
            text,
            size: 14,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}