import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/theme/app_colors.dart';

class NoExpensesWidget extends StatelessWidget {
  const NoExpensesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.center,
      children: [
        Opacity(opacity: 0.04, child: SvgPicture.asset(AppConstants.bill)),
        const Text('You don\'t have any expenses',
            style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w600,
                color: AppColors.primary))
      ],
    );
  }
}
