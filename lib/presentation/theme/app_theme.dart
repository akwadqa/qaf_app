import 'package:flutter/material.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/theme/app_colors.dart';

abstract class AppTheme{
  static ThemeData lightTheme(BuildContext context) => ThemeData(
      primarySwatch: createMaterialColor(AppColors.primary),
      appBarTheme: _appBarTheme(context),
    inputDecorationTheme: _inputDecorationTheme(context),
    textButtonTheme: _textButtonThemeData,
    elevatedButtonTheme: _elevatedButtonThemeData(context),
    bottomSheetTheme: _bottomSheetThemeData,
    floatingActionButtonTheme: _floatingActionButtonTheme,
    fontFamily: AppConstants.sFProText,
    listTileTheme: _listTileTheme
  );

  static AppBarTheme _appBarTheme(BuildContext context) => AppBarTheme(
      elevation: 0.0,
      backgroundColor: Colors.white10,
      foregroundColor: AppColors.primary,
      titleTextStyle: Theme.of(context).textTheme.headline6!.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary)
  );

  static const FloatingActionButtonThemeData _floatingActionButtonTheme = FloatingActionButtonThemeData(
      backgroundColor: AppColors.secondary
  );

  static const ListTileThemeData _listTileTheme = ListTileThemeData(
      iconColor: AppColors.primary
  );

  static BottomSheetThemeData get _bottomSheetThemeData => const BottomSheetThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(40.0), topRight: Radius.circular(40.0)))
  );

  static ElevatedButtonThemeData _elevatedButtonThemeData(BuildContext context) => ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(AppColors.secondary),
        shape: MaterialStateProperty.all(const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8.0)))),
        textStyle: MaterialStateProperty.all(Theme.of(context).textTheme.headline6!.copyWith(fontWeight: FontWeight.bold)),
        minimumSize: MaterialStateProperty.all(const Size(230.0, 50))
      )
  );

  static TextButtonThemeData get _textButtonThemeData => TextButtonThemeData(
      style: ButtonStyle(foregroundColor: MaterialStateProperty.all(Colors.grey))
  );

  static InputDecorationTheme _inputDecorationTheme(BuildContext context) => InputDecorationTheme(
    border: _inputBorder,
    enabledBorder: _inputBorder,
    focusedBorder: _inputBorder,
    errorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: _inputBorderWidth, color: Theme.of(context).colorScheme.error),
        borderRadius: _inputBorderRadius
    )
  );

  static const InputBorder _inputBorder = OutlineInputBorder(
      borderSide: BorderSide(width: _inputBorderWidth, color: AppColors.primary),
      borderRadius: _inputBorderRadius
  );

  static const double _inputBorderWidth = 0.5;
  static const BorderRadius _inputBorderRadius = BorderRadius.all(Radius.circular(8.0));

  static MaterialColor createMaterialColor(Color color) {
    List strengths = <double>[.05];
    final swatch = <int, Color>{};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (var strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}