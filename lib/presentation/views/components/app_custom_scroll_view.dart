import 'package:flutter/material.dart';
import 'package:qaf/presentation/theme/app_colors.dart';

class AppCustomScrollView extends StatelessWidget {
  const AppCustomScrollView({Key? key, required this.title, required this.body}) : super(key: key);
  final String title;
  final Widget body;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 40),
                Text(title, style: const TextStyle(
                        fontSize: 22.0,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
              ],
            )),
        body
      ],
    );
  }
}
