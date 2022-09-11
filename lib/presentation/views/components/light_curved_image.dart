import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../global/app_constants.dart';

class LightCurvedImage extends StatelessWidget {
  const LightCurvedImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(AppConstants.lightCurvedStyle, fit: BoxFit.fill);
  }
}
