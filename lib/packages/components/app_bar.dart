
import 'package:flutter/material.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/icon.dart';
import 'package:kissable_userapp/packages/components/text.dart';


class RoundedAppBar extends AppBar {
  RoundedAppBar({
    super.key,
    Widget? leading,
    super.title,
    super.actions,
    super.flexibleSpace,
    super.bottom,
    super.backgroundColor,
    super.foregroundColor,
    super.iconTheme,
    super.actionsIconTheme,
    super.primary = true,
    super.excludeHeaderSemantics = false,
    super.toolbarOpacity = 1.0,
    super.bottomOpacity = 1.0,
    super.toolbarHeight,
    super.leadingWidth,
    super.toolbarTextStyle,
    super.titleTextStyle,
    super.systemOverlayStyle,
  }) : super(
          leading: leading ?? const BackIcon(),
          centerTitle: false,
          titleSpacing: 0,
          elevation: 1,
          scrolledUnderElevation: 1,
        );
}

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final String? titleText;
  final VoidCallback? onTapBack;
  final bool backIcon;
  final bool centerTitle;
  final List<Widget>? action;
  final Color? backgroundColor;
  final Color? shadowColor;
  final double? elevation;
  final double? toolBarHeight;
  final Widget? leading;
  final bool showShadow;
  final PreferredSizeWidget ? bottom;

  const CommonAppBar({
    super.key,
    this.title,
    this.onTapBack,
    this.backIcon = true,
    this.action,
    this.centerTitle = false,
    this.backgroundColor,
    this.elevation,
    this.shadowColor,
    this.toolBarHeight,
    this.leading,
    this.showShadow = true,
    this.bottom, this.titleText,
  });

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
       preferredSize: preferredSize,
      child: AppBar(
        //shadowColor:context.colorScheme.onSurface.withAlpha(2) ,
        //  primary: true,

        titleSpacing: backIcon ? 5 : 5,
        backgroundColor: backgroundColor ?? context.colorScheme.primary,
        toolbarHeight: toolBarHeight,
        title: title ??  CommonText.regular(
          titleText??"",
          size: 16,
          color: context.colorScheme.secondary,
        ),
        leadingWidth:backIcon? 50 :50,
    /*   flexibleSpace: Container(
         decoration: BoxDecoration(
           gradient: AppGradients.of(context).buttonGradient,
           boxShadow: showShadow ?[
             BoxShadow(
               color: Color.fromRGBO(0, 0, 0, 0.16),
               offset: Offset(0, 4),
               spreadRadius: 0,
               blurRadius: 4,
             )
           ] : [],
         ),
       ),*/
       automaticallyImplyLeading: backIcon,
       bottom: bottom,
       leading: backIcon ? BackIcon() : leading,
        // leading: (leading ?? backIcon) != null ? BackIcon() : null,
        centerTitle: centerTitle,
        elevation: elevation ?? 4,
        shadowColor: shadowColor ?? Colors.black.withValues(alpha: 0.1),
        actions:action/*?.map((child) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 16.0), // Align with title
            child: child,
          );
        }).toList()*/,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
      ),
    );
  }

  @override
  Size get preferredSize =>  Size.fromHeight(toolBarHeight ?? kToolbarHeight);
}
