import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/screen/e_my_bookings/e_my_bookings_screen.dart';
import 'package:kissable_userapp/app_e_commerce/screen/my_subscription/my_subscription_screen.dart';
import 'package:kissable_userapp/app_e_commerce/screen/subscription_packages/subscription_packages_screen.dart';
import 'package:kissable_userapp/core/src/enums/enums.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';
import 'package:kissable_userapp/src/features/about_us/about_us_view.dart';
import 'package:kissable_userapp/src/features/contact_us/contact_us_view.dart';
import 'package:kissable_userapp/src/features/main/main_view.dart';
import 'package:kissable_userapp/src/features/main/news/news_view.dart';
import 'package:kissable_userapp/src/features/settings/settings_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/logic/main_controller.dart';

class DrawerView extends StatefulWidget {
  const DrawerView({super.key});

  @override
  State<DrawerView> createState() => _DrawerViewState();
}

class _DrawerViewState extends State<DrawerView> {
  MainController mainController = Get.put(MainController());
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
             // padding: EdgeInsets.zero,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Gap(kToolbarHeight),
                DrawerItemView(
                  icon: AppIcons.home,
                  onTap: () {
                    Navigator.pop(context);
                    mainController.onTabChange(BottomNavigationOption.home);
                    // Navigate to settings and replace the current route
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => MainView(option: BottomNavigationOption.home,)),
                    );
                  },
                  title:  S.current.home,
                ),
                Gap(30),
                Obx(() => authController.isLoggedIn.value
                    ? Column(
                        children: [
                          DrawerItemView(
                            icon: AppIcons.myBookings,
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => MainView(option: BottomNavigationOption.myBookings)),
                              );
                            },
                            title: S.current.my_bookings,
                          ),
                          Gap(30),
                        ],
                      )
                    : const SizedBox.shrink()),
                // DrawerItemView(
                //   icon: AppIcons.paymentSuccess,
                //   onTap: () {
                //     Navigator.pop(context);
                //     Get.to(() => SubscriptionPackagesScreen());
                //   },
                //   title: S.current.subscription,
                // ),
                // Gap(30),
                // DrawerItemView(
                //   icon: AppIcons.shoppingCart,
                //   onTap: () {
                //     Navigator.pop(context);
                //     Navigator.pushReplacement(
                //       context,
                //       MaterialPageRoute(builder: (_) => MainView(option: BottomNavigationOption.shopping)),
                //     );
                //   },
                //   title: S.current.shopping,
                // ),
                // Gap(30),
                Obx(() => authController.isLoggedIn.value
                    ? Column(
                        children: [
                          // DrawerItemView(
                          //   icon: AppIcons.clipboard,
                          //   onTap: () {
                          //     Navigator.pop(context);
                          //     Get.to(() => EMyBookingsScreen());
                          //   },
                          //   title: S.current.my_orders,
                          // ),
                          // Gap(30),
                          // DrawerItemView(
                          //   icon: AppIcons.paymentSuccess,
                          //   onTap: () {
                          //     Navigator.pop(context);
                          //     Get.to(() => MySubscriptionScreen());
                          //   },
                          //   title: S.current.my_subscription,
                          // ),
                          // Gap(30),
                        ],
                      )
                    : const SizedBox.shrink()),
            
                DrawerItemView(
                  icon: AppIcons.news,
                  onTap: () {
                    Navigator.pop(context);
                    // Navigator.pushReplacement(
                    //   context,
                    //   MaterialPageRoute(builder: (_) => MainView(option: BottomNavigationOption.shopping,)),
                    // );
                    // Navigate to settings and replace the current route
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => NewsView()),
                    );
                  },
                  title: S.current.news,
                ),
                Gap(30),
            
                DrawerItemView(
                  icon: AppIcons.contactUs,
                  onTap: () {
                    Navigator.pop(context);
            
                    // Navigate to settings and replace the current route
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => ContactUsView()),
                    );
                  },
                  title: S.current.contact_us,
                ),
                Gap(30),
            
                DrawerItemView(
                  icon: AppIcons.aboutUs,
                  onTap: () {
                    Navigator.pop(context);
            
                    // Navigate to settings and replace the current route
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => AboutUsView()),
                    );
                  },
                  title: S.current.about_us,
                ),
                Gap(30),
            
                Obx(() => authController.isLoggedIn.value
                    ? Column(
                        children: [
                          DrawerItemView(
                            icon: AppIcons.profile,
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => MainView(option: BottomNavigationOption.myProfile)),
                              );
                            },
                            title: S.current.profile,
                          ),
                          Gap(30),
                        ],
                      )
                    : const SizedBox.shrink()),
            
                // DrawerItemView(
                //   icon: AppIcons.news,
                //   onTap: () {
                //     Navigator.pop(context);
                //     Get.to(SubscriptionPackagesScreen());
                //     // Navigate to settings and replace the current route
                //     /*   Navigator.pushReplacement(
                //       context,
                //       MaterialPageRoute(builder: (_) => ProfileView()),
                //     );*/
                //   },
                //   title: S.current.e_commerce,
                // ),
                // Gap(30),
            
                DrawerItemView(
                  icon: AppIcons.settings,
                  onTap: () {
                    Navigator.pop(context);
            
                    // Navigate to settings and replace the current route
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => SettingsView()),
                    );
                  },
                  title: S.current.setting,
                ),
                Gap(30),
            
                // DrawerItemView(
                //   icon: AppIcons.notification,
                //   onTap: () {
                //     Navigator.pop(context);
                //
                //     // Navigate to settings and replace the current route
                //     Navigator.pushReplacement(
                //       context,
                //       MaterialPageRoute(builder: (_) => NotificationView()),
                //     );
                //   },
                //   title: S.current.notifications,
                // ),
                Gap(40),
                Obx(() => authController.isLoggedIn.value
                    ? DrawerItemView(
                        icon: AppIcons.logout,
                        onTap: _handleLogout,
                        title: S.current.logout,
                      )
                    : const SizedBox.shrink()),
                Gap(40),
              ],
            ),
          ),
          Obx(() {
            if (mainController.isLoggingOut.value) {
              return Container(
                color: context.colorScheme.onSurface.withOpacity(0.5),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        color: context.colorScheme.secondary,
                      ),
                    ],
                  ),
                ),
              );
            }
            return SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Future<void> _handleLogout() async {
    try {
      // Show loader
      mainController.isLoggingOut.value = true;

      // Add a small delay to show the loader (optional)
      await Future.delayed(Duration(milliseconds: 500));

      // Perform logout operations
      await mainController.logoutUser();

      // Hide loader
      mainController.isLoggingOut.value = false;

    } catch (e) {
      // Hide loader in case of error
      mainController.isLoggingOut.value = false;

      // Show error message
      Get.snackbar(
        "Error",
        "Failed to logout. Please try again.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    }
  }
}

class DrawerItemView extends StatelessWidget {
  const DrawerItemView({
    super.key,
    required this.icon,
    required this.onTap,
    required this.title,
  });

  final String icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 50),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          visualDensity: VisualDensity(
            horizontal: VisualDensity.minimumDensity,
            vertical: VisualDensity.minimumDensity,
          ),
          dense: false,
          leading: SvgImageFromAsset(
            icon,
            color: context.colorScheme.surface,
            height: 21,
            width: 21,
            fit: BoxFit.cover,
          ),
          title: CommonText.regular(
            title,
            color: context.colorScheme.surface,
            size: 16,
          ),
          //Text(text, style: GoogleFonts.poppins(color: Colors.white, fontSize: 16)),
          onTap: onTap,
        ),
      ),
    );
  }
}
