import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerView(),
      appBar: AppBar(
        //backIcon: false,
        title: CommonText.regular(
          "Notifications",
          color: context.colorScheme.surface,
          size: 16,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Gap(12),
            NotificationCard(
              title: "Lorem ipsum dolor sit amet, consectetur",
              description:
                  "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut",
              time: "09:49 AM",
              isNew: true,
            ),
            NotificationCard(
              title: "Lorem ipsum dolor sit amet, consectetur...",
              description:
                  "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut",
              time: "09:49 AM",
              isNew: false,
            ),
            NotificationCard(
              title: "Lorem ipsum dolor sit amet, consectetur...",
              description:
                  "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut",
              time: "09:49 AM",
              isNew: false,
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final bool isNew;

  const NotificationCard({
    required this.title,
    required this.description,
    required this.time,
    required this.isNew,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: !isNew
            ? context.colorScheme.surface
            : context.colorScheme.onSecondaryContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: !isNew
              ? context.colorScheme.inverseSurface
              : context.colorScheme.primary,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: context.colorScheme.primary,
            child: SvgImageFromAsset(
              AppIcons.notificationLeft,
              height: 18.9,
              width: 18.9,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText.semiBold(
                  title,
                  color: context.colorScheme.inversePrimary,
                  size: 10,
                ),
                Gap(5),
                CommonText.regular(
                  description,
                  color: context.colorScheme.onPrimaryFixedVariant,
                  size: 10,
                ),
                Gap(5),
                CommonText.medium(
                  time,
                  color: context.colorScheme.inversePrimary,
                  size: 12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
