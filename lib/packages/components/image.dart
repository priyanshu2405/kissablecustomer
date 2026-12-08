import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';



class ImageFromAsset extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Color? color;
  final bool matchTextDirection;

  const ImageFromAsset(
    this.image, {
    this.height,
    this.width,
    this.color,
    this.fit = BoxFit.contain,
    this.matchTextDirection = true,
    super.key,
  });

  const ImageFromAsset.square(
    this.image, {
    double size = 24,
    this.color,
    this.fit = BoxFit.contain,
    this.matchTextDirection = true,
    super.key,
  })  : height = size,
        width = size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      fit: fit,
      color: color,
      width: width,
      height: height,
      matchTextDirection: matchTextDirection,
    );
  }
}

class SvgImageFromAsset extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Color? color;
  final bool matchTextDirection;

  const SvgImageFromAsset(
    this.image, {
    this.height,
    this.width,
    this.color,
    this.fit = BoxFit.contain,
    this.matchTextDirection = true,
    super.key,
  });

  const SvgImageFromAsset.square(
    this.image, {
    double size = 24,
    this.color,
    this.fit = BoxFit.contain,
    this.matchTextDirection = true,
    super.key,
  })  : height = size,
        width = size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      image,
      fit: fit,
      color: color,
      width: width,
      height: height,
      matchTextDirection: matchTextDirection,
    );
  }
}

class SvgImageFromNetwork extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Color? color;
  final bool matchTextDirection;

  const SvgImageFromNetwork(
    this.imageUrl, {
    this.height,
    this.width,
    this.color,
    this.fit = BoxFit.contain,
    this.matchTextDirection = true,
    super.key,
  });

  const SvgImageFromNetwork.square(
    this.imageUrl, {
    double size = 24,
    this.color,
    this.fit = BoxFit.contain,
    this.matchTextDirection = true,
    super.key,
  })  : height = size,
        width = size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.network(
      imageUrl,
      fit: fit,
      color: color,
      width: width,
      height: height,
      matchTextDirection: matchTextDirection,
    );
  }
}

/*
class CachedImage extends StatelessWidget {
  final String imageUrl;
  final String placeholder;
  final Widget? placeholderWidget;
  final double width;
  final double height;
  final BoxFit fit;
  final Color? color;
  final bool matchTextDirection;

  const CachedImage({
    required this.imageUrl,
    this.placeholder = "",
    this.placeholderWidget,
    this.width = 24,
    this.height = 24,
    this.fit = BoxFit.fill,
    this.color,
    this.matchTextDirection = true,
    super.key,
  }) : assert(placeholderWidget == null);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      width: width,
      height: height,
      imageUrl: imageUrl,
      placeholder: (context, url) =>
          placeholderWidget ??
          (placeholder.isEmpty
              ? const SizedBox.shrink()
              :   ImageFromAsset.square(
                  AppIcons.placeHolder,
                  fit: BoxFit.fill,
                )),
      errorWidget: (context, url, error) =>
          placeholderWidget ??
          (placeholder.isEmpty
              ? const SizedBox.shrink()
              :  ImageFromAsset.square(
                  AppIcons.placeHolder,
                  fit: BoxFit.fill,
                )),
      fit: fit,
      useOldImageOnUrlChange: false,
    );
  }
}
class NetworkImageBuilder extends StatelessWidget {
  const NetworkImageBuilder({
    super.key,
    required this.imageUrl,
    required this.placeholderBuilder,
    this.fit,
    this.height,
    this.width,
    this.onPressed,
    this.onLongPressed,
    this.shape,
    this.borderRadius,
  });

  const NetworkImageBuilder.square({
    super.key,
    required this.imageUrl,
    required this.placeholderBuilder,
    this.fit,
    this.onPressed,
    this.onLongPressed,
    this.borderRadius,
    double size = 48,
  })  : height = size,
        width = size,
        shape = BoxShape.rectangle;

  const NetworkImageBuilder.circle({
    super.key,
    required this.imageUrl,
    required this.placeholderBuilder,
    this.fit,
    this.onPressed,
    this.onLongPressed,
    double size = 48,
  })  : height = size,
        width = size,
        shape = BoxShape.circle,
        borderRadius = null;

  final String? imageUrl;
  final double? height;
  final double? width;
  final WidgetBuilder placeholderBuilder;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPressed;
  final BoxShape? shape;
  final BoxFit? fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final imageUrl = this.imageUrl ?? "";

    final effectiveShape = shape ?? BoxShape.rectangle;
    final effectiveBorderRadius = effectiveShape == BoxShape.circle ? null : borderRadius;
    final effectiveShapeBorder = switch (effectiveShape) {
      BoxShape.rectangle => RoundedRectangleBorder(borderRadius: effectiveBorderRadius ?? BorderRadius.zero),
      BoxShape.circle => const CircleBorder(),
    };

    Widget child = Visibility(
      visible: imageUrl.isNotEmpty,
      replacement: Container(
        height: height,
        width: width,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        decoration: ShapeDecoration(shape: effectiveShapeBorder),
        child: Builder(builder: placeholderBuilder),
      ),
      child: ExtendedImage.network(
        imageUrl,
        height: height,
        width: width,
        fit: fit ?? BoxFit.cover,
        shape: effectiveShape,
        borderRadius: effectiveBorderRadius,
        enableLoadState: true,
        loadStateChanged: (state) {
          if (state.extendedImageLoadState == LoadState.failed || state.extendedImageLoadState == LoadState.loading) {
            return placeholderBuilder(context);
          }
          return null;
        },
      ),
    );

    if (onPressed != null || onLongPressed != null) {
      child = GestureDetector(
        onTap: onPressed,
        onLongPress: onLongPressed,
        child: child,
      );
    }

    return Material(
      type: MaterialType.card,
      shape: effectiveShapeBorder,
      child: child,
    );
  }
}*/
