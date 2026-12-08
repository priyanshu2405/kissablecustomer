import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/screen/cart/my_cart_screen.dart';
import 'package:kissable_userapp/app_e_commerce/screen/products/products_screen.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/packages/resources/src/images.dart';
import 'package:kissable_userapp/src/features/main/home/home_screen_1.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/my_bookings_view.dart';
import 'package:kissable_userapp/src/features/main/profile/edit_profile/edit_profile_view.dart';
import 'package:kissable_userapp/src/features/main/profile/profile_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/logic/main_controller.dart';
import 'package:kissable_userapp/src/utils/common_language_bottom_sheet.dart';

class MainView extends StatefulWidget {
  final BottomNavigationOption option;
  const MainView({super.key, required this.option});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  // MainController mainController = Get.find<MainController>();
  MainController mainController = Get.put(MainController());

  @override
  void initState() {
    super.initState();
    mainController.navOption = widget.option;
  }



  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainController>(
      builder: (controller) {
        return WillPopScope(
          onWillPop: () async {
            if (controller.navOption == BottomNavigationOption.home) {
              // Close app properly
              SystemNavigator.pop();
              return false; // Return false because we already handled it
            } else {
              controller.onTabChange(BottomNavigationOption.home);
              return false;
            }
          },
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            extendBody: true,
            endDrawerEnableOpenDragGesture: true,
            drawer: DrawerView(),
            appBar: AppBar(
              automaticallyImplyLeading: true,
              title: CommonText.regular(
                controller.navOption.title,
                color: context.colorScheme.surface,
                size: 16,
              ),
              actions: [
                controller.navOption == BottomNavigationOption.home
                    ? Row(
                      children: [
                        // InkWell(
                        //   onTap: () {
                        //     Navigator.push(
                        //       context,
                        //       MaterialPageRoute(builder: (_) => NotificationView()),
                        //     );
                        //   },
                        //   child: SvgImageFromAsset(AppIcons.notification),
                        // ),
                        // Gap(18),
                        InkWell(
                          onTap: () {
                            _showLanguageBottomSheet(context);
                          },
                          child: Image.asset(
                            AppImages.languageImages,
                            height: 20,
                            width: 20,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    )
                    : controller.navOption == BottomNavigationOption.myProfile
                    ? InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => EditProfileView()),
                        );
                      },
                      child: CommonText.regular(
                        S.current.edit,
                        size: 14,
                        color: context.colorScheme.surface,
                      ),
                    )
                    /*: controller.navOption == BottomNavigationOption.shopping
                    ? Obx(() {
                      final auth = Get.find<AuthController>();
                      if (!auth.isLoggedIn.value) return SizedBox.shrink();
                      return InkWell(
                        onTap: () {
                          Get.to(() => MyCartScreen());
                        },
                        child: Icon(
                          Icons.shopping_cart_outlined,
                          color: context.colorScheme.secondary,
                        ),
                      );
                    })*/
                    : SizedBox.shrink(),
                Gap(16),
              ],
            ),
            primary: true,
            body: Builder(
              builder: (context) {
                switch (controller.navOption) {
                  case BottomNavigationOption.home:
                    return HomeView();
                  case BottomNavigationOption.myBookings:
                    return MyBookingsView();
                  // case BottomNavigationOption.shopping:
                  //   return ProductsScreen();
                  case BottomNavigationOption.myProfile:
                    return ProfileView();
                }
              },
            ),

            /*  body: Builder(
              builder: (context) {
                final child = switch (change_password.navOption) {
                  BottomNavigationOption.home => HomeView(),
                  BottomNavigationOption.myBookings => MyBookingsView(),
                  BottomNavigationOption.k9News => NewsView(),
                  BottomNavigationOption.myProfile => ProfileView(),
                 _ => HomeView(),
                };
                return PopScope(
                  onPopInvokedWithResult: (value, result) async {
                    if (value) {
                      return;
                    }
                    if (change_password.navOption == BottomNavigationOption.home) {
                      context.navigator.pop(result);
                    }
                  },
                  child: child,
                );
              },
            ),*/
            bottomNavigationBar: BottomAppBar(
              color: context.colorScheme.primary,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  //    SizedBox.shrink(),
                  BuildNavItem(
                    icon: AppIcons.home,
                    label: S.current.home,
                    index: 0,
                    onTabChanged: (value) => controller.onTabChange(value),
                    value: BottomNavigationOption.home,
                  ),
                  BuildNavItem(
                    icon: AppIcons.myBookings,
                    label: S.current.my_bookings,
                    index: 1,
                    onTabChanged: (value) => requireLogin(
                      () => controller.onTabChange(value),
                    ),
                    value: BottomNavigationOption.myBookings,
                  ),
                  // BuildNavItem(
                  //   icon: AppIcons.news,
                  //   label: S.current.k9_news,
                  //   index: 2,
                  //   onTabChanged: (value) => controller.onTabChange(value),
                  //   value: BottomNavigationOption.k9News,
                  // ),
                  // BuildNavItem(
                  //   icon: AppIcons.shoppingCart,
                  //   label: S.current.shopping,
                  //   index: 2,
                  //   onTabChanged: (value) => controller.onTabChange(value),
                  //   value: BottomNavigationOption.shopping,
                  // ),
                  BuildNavItem(
                    icon: AppIcons.profile,
                    label: S.current.my_profile,
                    index: 3,
                    onTabChanged: (value) => requireLogin(
                      () => controller.onTabChange(value),
                    ),
                    value: BottomNavigationOption.myProfile,
                  ),
                  //SizedBox.shrink(),
                ],
              ),
            ),
            /* bottomNavigationBar: BottomNavigationBar(
              currentIndex: _selectedIndex,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: context.colorScheme.surface,
              unselectedItemColor: context.colorScheme.surface,
              enableFeedback: true,
              landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
              backgroundColor: context.colorScheme.primary,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              items: [
                BottomNavigationBarItem(
                  backgroundColor: context.colorScheme.primary,
                  icon: Icon(Icons.home, color: context.colorScheme.surface),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.book),
                  label: "My Bookings",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.article),
                  label: "K9 News",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: "My Profile",
                ),
              ],
            ),*/
          ),
        );
      },
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext bottomSheetContext) {
        return CommonLanguageBottomSheet();
      },
    );
  }
}

class BuildNavItem extends StatelessWidget {
  final String? icon;
  final String? label;
  final int? index;
  final ValueSetter<BottomNavigationOption>? onTabChanged;
  final BottomNavigationOption? value;

  const BuildNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.index,
    required this.onTabChanged,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: () {
        if (value != null && onTabChanged != null) {
          onTabChanged!(value!);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Gap(10),
          SvgImageFromAsset(
            icon ?? "",
            height: 24,
            width: 24,
            color: context.colorScheme.surface,
          ),
          const Gap(5),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: CommonText.medium(
                label ?? "",
                size: 10,
                color: context.colorScheme.surface,
                overflow: TextOverflow.visible,
              ),
            ),
          ),
          const Gap(15),
        ],
      ),
    );
  }
}

/*  items: [
              BottomNavigationBarItem(
                icon: SvgImageFromAsset(
                  AppIcons.home ?? "",
                  height: 24,
                  width: 24,
                  color: context.colorScheme.surface,
                ),
label: "Home",
                backgroundColor: context.colorScheme.primary,
              ),
              BottomNavigationBarItem(
                icon: SvgImageFromAsset(
                  AppIcons.myBookings ?? "",
                  height: 24,
                  width: 24,
                  color: context.colorScheme.surface,
                ),
                label: "My Bookings",
                backgroundColor: context.colorScheme.primary,

              ),
              BottomNavigationBarItem(
                icon: SvgImageFromAsset(
                  AppIcons.news ?? "",
                  height: 24,
                  width: 24,
                  color: context.colorScheme.surface,
                ),
                label: "K9 news",
                backgroundColor: context.colorScheme.primary,

              ),
              BottomNavigationBarItem(
                icon: SvgImageFromAsset(
                  AppIcons.profile ?? "",
                  height: 24,
                  width: 24,
                  color: context.colorScheme.surface,
                ),
                label: "Profile",
                backgroundColor: context.colorScheme.primary,

              ),
            ],*/
