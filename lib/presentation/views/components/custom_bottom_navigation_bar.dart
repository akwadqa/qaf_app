import 'package:flutter/material.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/theme/app_colors.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar(
      {super.key,
      required this.currentIndex,
      required this.onPressed,
      required this.onFloatingActionButtonPressed,
      required this.labels});
  final int currentIndex;
  final void Function(int index) onPressed;
  final void Function() onFloatingActionButtonPressed;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110.0,
      child: Stack(
        alignment: AlignmentDirectional.topCenter,
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            margin: const EdgeInsets.only(top: 20.0),
            padding: const EdgeInsets.only(bottom: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40.0),
                topRight: Radius.circular(40.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor,
                  offset: Offset(0, 0),
                  blurRadius: AppConstants.blurRadius,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                BnbIcon(
                    onPressed: () => onPressed(0),
                    label: labels[0],
                    icon: Icons.receipt_long,
                    isSelected: currentIndex == 0),
                BnbIcon(
                    onPressed: () => onPressed(1),
                    label: labels[1],
                    icon: Icons.account_circle_outlined,
                    isSelected: currentIndex == 1),
              ],
            ),
          ),
          FloatingActionButton(
            onPressed: onFloatingActionButtonPressed,
            child: const Icon(Icons.add, size: 35.0),
          )
        ],
      ),
    );
  }
}

class BnbIcon extends StatelessWidget {
  const BnbIcon(
      {super.key,
      required this.onPressed,
      required this.label,
      required this.icon,
      required this.isSelected});
  final void Function() onPressed;
  final String label;
  final IconData icon;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: onPressed,
        icon: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 25.0),
            Text(label,
                style: TextStyle(
                    fontSize: 10.0,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.mediumLightGray)),
            if (isSelected) const Icon(Icons.circle, size: 8.0)
          ],
        ),
        iconSize: 50.0,
        color: isSelected ? AppColors.primary : AppColors.mediumLightGray);
  }
}
