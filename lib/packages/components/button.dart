
import 'package:flutter/material.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';

class BottomPersistenceButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool transparent;
  final bool isLoading;

  const BottomPersistenceButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.transparent = true,
    this.backgroundColor,
    this.foregroundColor,  this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget child = SafeArea(
      minimum: const EdgeInsets.symmetric(vertical: 35,horizontal: 20),
      child: IntrinsicHeight(
        child: _Button(
          isLoading: isLoading,
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          onPressed: onPressed,
          label: label,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );

    if (!transparent) {
      final theme = Theme.of(context);
      final bottomAppBarTheme = theme.bottomAppBarTheme;
      child = Material(
        color: bottomAppBarTheme.color,
        shadowColor: theme.colorScheme.shadow,
        elevation: bottomAppBarTheme.elevation ?? 0,
        child: child,
      );
    }
    return child;
  }
}

class PrimaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final double? fontSize;
  final Gradient? gradient;
  final double? radius;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.backgroundColor,
    this.padding,
    this.fontSize,
    this.gradient,
    this.radius,  this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return _Button(
      label: label,
      radius: radius,
      gradient: gradient,
      onPressed: onPressed,
     backgroundColor: backgroundColor ?? context.colorScheme.primary,
      foregroundColor: colorScheme.onSurface,
      padding: padding,
      fontSize: fontSize,
      isLoading: isLoading,
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final double? fontSize;
  final Gradient? gradient;
  final double? radius;

  const SecondaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.backgroundColor,
    this.padding,
    this.fontSize,
    this.gradient,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    //final colorScheme = Theme.of(context).colorScheme;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor?? Colors.transparent,
        shadowColor: Colors.transparent,
        foregroundColor: Colors.transparent,
        side: BorderSide(
          color: context.colorScheme.onSurface,
          width: 1,
        ),
        padding: padding ??
            const EdgeInsets.symmetric(
              vertical: 13,
              horizontal: 10,
            ),
        //shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: onPressed,
      child: Center(
        child: CommonText.medium(label,
          size: fontSize ?? 16,
          color: context.colorScheme.inversePrimary,
        ),
      ),
    );
  }
}

class TertiaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;

  const TertiaryButton({
    super.key,
    required this.onPressed,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return _Button(
      label: label,
      onPressed: onPressed,
      backgroundColor: colorScheme.tertiaryContainer,
      foregroundColor: colorScheme.onTertiary,
    );
  }
}

class ErrorButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final double? radius;

  const ErrorButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return _Button(
      radius: radius,
      label: label,
      onPressed: onPressed,
      backgroundColor: colorScheme.error,
      foregroundColor: colorScheme.onError,
    );
  }
}

class _Button extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? radius;
  final EdgeInsets? padding;
  final OutlinedBorder? shape;
  final double? fontSize;
  final Gradient? gradient;
  final bool isLoading;

  const _Button({
    required this.onPressed,
    required this.label,
    this.backgroundColor,
    this.foregroundColor,
    this.gradient,
    this.radius,
    this.shape,
    this.padding,
    this.fontSize,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor??context.colorScheme.primary,
        shadowColor: Colors.transparent,
        foregroundColor: Colors.transparent,
        padding: padding ??
            const EdgeInsets.symmetric(
              vertical: 13,
              horizontal: 10,
            ),
        //shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: onPressed,
      child: Center(
        child: isLoading
            ? SizedBox(
          width: (fontSize ?? 18) + 2, // Slightly larger than text size
          height: (fontSize ?? 18) + 2,
          child: CircularProgressIndicator(
            strokeWidth: 2.0,
            valueColor: AlwaysStoppedAnimation<Color>(
              context.colorScheme.surface, // Match text color
            ),
          ),
        )
            : CommonText.semiBold(label,
            size: fontSize ?? 18,
            color: context.colorScheme.surface,
        ),
      ),
    );
  }
}

class BorderButton extends StatelessWidget {
  final String btnText;
  final void Function()? onPress;
  final Color? textColor;
  final Color? bgColor;

  const BorderButton({
    super.key,
    required this.btnText,
    this.onPress,
    this.textColor,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: bgColor ?? context.colorScheme.surface,
        // backgroundColor: context.colorScheme.surface,
        padding: const EdgeInsets.symmetric(
          vertical: 13,
          horizontal: 10,
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: context.colorScheme.surfaceTint.withValues(alpha: 0.5),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(9.4),
        ),
      ),
      onPressed: onPress,
      child: Center(
        child: CommonText.semiBold(
          btnText,
          size: 16,
          color: textColor ?? context.colorScheme.surfaceTint,
        ),
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String icon;
  final double? size;
  final Color? color;

  const ActionButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: ButtonStyle(visualDensity: VisualDensity.compact),
      onPressed: onPressed,
      icon: SvgImageFromAsset.square(
        icon,
        size: size ?? 24,
        color: color,
      ),
    );
  }
}
