import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 8.0),
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 3.0, color: Colors.black.withOpacity(0.16))
          ]),
      child: IconButton(icon: const BackButton(), onPressed: context.popRoute),
    );
  }
}