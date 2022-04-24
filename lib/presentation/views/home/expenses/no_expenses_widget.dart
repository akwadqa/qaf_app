import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:qaf/presentation/theme/app_colors.dart';


class NoExpensesWidget extends StatelessWidget {
  const NoExpensesWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.center,
      children: [
        Opacity(
            opacity: 0.04,
            child: SvgPicture.asset(AppConstants.bill)),
        Text(AppLocalizations.of(context)!.noExpenses, style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: AppColors.primary))
      ],
    );
  }
}
