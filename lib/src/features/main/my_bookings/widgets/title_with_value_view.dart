import 'package:flutter/material.dart';
import 'package:kissable_userapp/packages/components/text.dart';

class TitleWithValueView extends StatelessWidget {
  final String label;
  final String value;
  const TitleWithValueView({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2,child: CommonText.regular(label, size: 12),),

        Expanded(child: CommonText.regular(":", size: 14),),

        Expanded(flex: 3,child: CommonText.regular(value, size: 12,maxLines: 2,overflow: TextOverflow.ellipsis,),),
      ],
    );
  }
}
