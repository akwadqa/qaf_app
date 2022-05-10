import 'package:flutter/material.dart';

class AppRoundedCorners extends StatelessWidget {
  const AppRoundedCorners({Key? key, required this.child}) : super(key: key);
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(5.0)),
      child: child,
    );
  }
}