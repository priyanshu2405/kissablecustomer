// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:get/get.dart';
// import 'package:kissable_userapp/app_e_commerce/controller/e_main_controller.dart';
// import 'package:kissable_userapp/app_e_commerce/screen/e_my_bookings/e_my_bookings_screen.dart';
// import 'package:kissable_userapp/core/src/enums/enums.dart';
// import 'package:kissable_userapp/core/src/extension/context_extension.dart';
// import 'package:kissable_userapp/packages/components/drawer_view.dart';
// import 'package:kissable_userapp/packages/components/image.dart';
// import 'package:kissable_userapp/packages/components/text.dart';
// import 'package:kissable_userapp/packages/resources/src/icons.dart';
// import 'package:kissable_userapp/src/features/main/home/home_screen_1.dart';
// import 'package:kissable_userapp/src/features/main/my_bookings/my_bookings_view.dart';
// import 'package:kissable_userapp/src/features/main/profile/profile_view.dart';
// import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
//
// class ECommerceMainView extends StatefulWidget {
//   final BottomNavigationOption1 option;
//   const ECommerceMainView({super.key, required this.option});
//
//   @override
//   State<ECommerceMainView> createState() => _ECommerceMainViewState();
// }
//
// class _ECommerceMainViewState extends State<ECommerceMainView> {
//   // MainController mainController = Get.find<MainController>();
//   EMainController mainController = Get.put(EMainController());
//
//   @override
//   void initState() {
//     super.initState();
//     mainController.navOption = widget.option;
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<EMainController>(
//       builder: (controller) {
//         return Scaffold(
//           resizeToAvoidBottomInset: false,
//           extendBody: true,
//           endDrawerEnableOpenDragGesture: true,
//           drawer: DrawerView(),
//           appBar: AppBar(
//             automaticallyImplyLeading: true,
//             title: CommonText.regular(
//               controller.navOption.title,
//               color: context.colorScheme.surface,
//               size: 16,
//             ),
//             // actions: [
//             //   controller.navOption == BottomNavigationOption1.home
//             //       ? Row(
//             //     children: [
//             //
//             //       InkWell(
//             //         onTap: () {
//             //           _showLanguageBottomSheet(context);
//             //         },
//             //         child: Image.asset(AppImages.languageImages,height: 20,width: 20,color: Colors.white,),
//             //       ),
//             //     ],
//             //   )
//             //       : controller.navOption == BottomNavigationOption1.myProfile
//             //       ? InkWell(
//             //     onTap: () {
//             //       Navigator.push(
//             //         context,
//             //         MaterialPageRoute(builder: (_) => EditProfileView()),
//             //       );
//             //     },
//             //     child: CommonText.regular(
//             //       "Edit",
//             //       size: 14,
//             //       color: context.colorScheme.surface,
//             //     ),
//             //   )
//             //       : SizedBox.shrink(),
//             //   Gap(16),
//             // ],
//           ),
//           primary: true,
//           body: Builder(
//             builder: (context) {
//               switch (controller.navOption) {
//                 case BottomNavigationOption1.home:
//                   return HomeView();
//                 case BottomNavigationOption1.myBookings:
//                   return MyBookingsView();
//                 case BottomNavigationOption1.myOrders:
//                   return EMyBookingsScreen();
//                 case BottomNavigationOption1.myProfile:
//                   return ProfileView();
//               }
//             },
//           ),
//           bottomNavigationBar: BottomAppBar(
//             color: context.colorScheme.primary,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 //    SizedBox.shrink(),
//                 BuildNavItem(
//                   icon: AppIcons.home,
//                   label: S.current.home,
//                   index: 0,
//                   onTabChanged: (value) => controller.onTabChange(value),
//                   value: BottomNavigationOption1.home,
//                 ),
//                 BuildNavItem(
//                   icon: AppIcons.myBookings,
//                   label: S.current.my_bookings,
//                   index: 1,
//                   onTabChanged: (value) => controller.onTabChange(value),
//                   value: BottomNavigationOption1.myBookings,
//                 ),
//                 BuildNavItem(
//                   icon: AppIcons.listCheck,
//                   label: S.current.my_orders,
//                   index: 2,
//                   onTabChanged: (value) => controller.onTabChange(value),
//                   value: BottomNavigationOption1.myOrders,
//                 ),
//                 BuildNavItem(
//                   icon: AppIcons.profile,
//                   label: S.current.my_profile,
//                   index: 3,
//                   onTabChanged: (value) => controller.onTabChange(value),
//                   value: BottomNavigationOption1.myProfile,
//                 ),
//                 //SizedBox.shrink(),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
// }
//
// class BuildNavItem extends StatelessWidget {
//   final String? icon;
//   final String? label;
//   final int? index;
//   final ValueSetter<BottomNavigationOption1>? onTabChanged;
//   final BottomNavigationOption1? value;
//
//   const BuildNavItem({
//     super.key,
//     required this.icon,
//     required this.label,
//     required this.index,
//     required this.onTabChanged,
//     required this.value,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkResponse(
//       onTap: () {
//         if (value != null && onTabChanged != null) {
//           onTabChanged!(value!);
//         }
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Gap(10),
//           SvgImageFromAsset(
//             icon ?? "",
//             height: 24,
//             width: 24,
//             color: context.colorScheme.surface,
//           ),
//           const Gap(5),
//           Flexible(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 5),
//               child: CommonText.medium(
//                 label ?? "",
//                 size: 10,
//                 color: context.colorScheme.surface,
//                 overflow: TextOverflow.visible,
//               ),
//             ),
//           ),
//           const Gap(15),
//         ],
//       ),
//     );
//   }
// }
//
//
