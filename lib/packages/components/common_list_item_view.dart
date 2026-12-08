import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/image.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/packages/resources/src/icons.dart';

class CommonListItemView extends StatefulWidget {
  final String? name;
  final String? imageUrl;
  final double? rating;
  final String? address;
  final dynamic distance;
  const CommonListItemView({
    super.key,
    this.name,
    this.imageUrl,
    this.rating,
    this.address,
    this.distance,
  });

  @override
  State<CommonListItemView> createState() => _CommonListItemViewState();
}

class _CommonListItemViewState extends State<CommonListItemView> {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container(
        //   height: 77,
        //   width: 77,
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(6),
        //     image: DecorationImage(image: AssetImage(AppImages.dummyImages)),
        //     border: Border.all(color: context.colorScheme.outline),
        //   ),
        // ),
        Container(
          height: 77,
          width: 77,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: context.colorScheme.outline),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.network(
              "${widget.imageUrl}",
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value:
                        loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                (loadingProgress.expectedTotalBytes ?? 1)
                            : null,
                  ),
                );
              },
              errorBuilder:
                  (context, error, stackTrace) =>
                      Icon(Icons.broken_image, size: 40, color: Colors.grey),
            ),
          ),
        ),
        Gap(11),
        Expanded(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: CommonText.medium(
                      '${widget.name}',
                      // '${widget.userData.}',
                      size: 14,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SvgImageFromAsset(AppIcons.star, height: 20, width: 20),
                      Gap(5),
                      CommonText.regular('${widget.rating}', size: 12),
                    ],
                  ),
                ],
              ),
              Gap(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgImageFromAsset(
                    AppIcons.locationPrimary,
                    height: 18,
                    width: 18,
                  ),
                  Gap(6),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText.regular(
                          '${widget.address}',
                          size: 12,
                          maxLines: 3,
                          color: context.colorScheme.onPrimary,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Gap(8),
                        CommonText.regular(
                          '${widget.distance}',
                          size: 12,
                          color: context.colorScheme.onPrimary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
