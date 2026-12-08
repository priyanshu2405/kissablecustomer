import 'package:flutter/material.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';


void showSnackbar(String message, BuildContext context, {Color? bgColor}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(seconds: 3),
      dismissDirection: DismissDirection.up,
      content: Text(
        message,
        style:  TextStyle(color: context.colorScheme.secondary),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: bgColor ?? context.colorScheme.primary,
    ),
  );
}

class NameListContainer extends StatelessWidget {
  final List<String> names;

  const NameListContainer({super.key, required this.names});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 10).copyWith(top: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
          names.length,
          (index) => Text(
            '${index + 1}. ${names[index]}',
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}




