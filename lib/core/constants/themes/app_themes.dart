import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:favorite_phrases/core/constants/themes/app_colors.dart';

final class const AppThemes._() {
  static const gradient = LinearGradient(
    begin: .topCenter,
    end: .bottomCenter,
    colors: [
      AppColors.background1,
      AppColors.background2,
      AppColors.background3,
    ],
  );

  static const systemUiOverlayStyle = SystemUiOverlayStyle(
    systemStatusBarContrastEnforced: false,
    statusBarColor: AppColors.background1,
    statusBarIconBrightness: .dark,
    systemNavigationBarContrastEnforced: false,
    systemNavigationBarColor: AppColors.background3,
    systemNavigationBarIconBrightness: .dark,
  );

  static final appBar = AppBarTheme(
    surfaceTintColor: Colors.transparent,
    backgroundColor: AppColors.background1,
    foregroundColor: AppColors.darkGrey,
    systemOverlayStyle: systemUiOverlayStyle,
  );

  static const iconTheme = IconThemeData(
    color: AppColors.darkGrey,
    size: 20,
  );

  static const textSelectionTheme = TextSelectionThemeData(
    cursorColor: AppColors.darkGrey,
    selectionColor: Color.fromARGB(80, 100, 100, 100),
    selectionHandleColor: AppColors.darkGrey,
  );

  static final themeData = ThemeData(
    brightness: .light,
    scaffoldBackgroundColor: AppColors.background3,
    appBarTheme: appBar,
    iconTheme: iconTheme,
    textSelectionTheme: textSelectionTheme,
    fontFamily: "ChelseaMarket",
  );

  static const stdPadding = EdgeInsets.all(10);

  static const stdBorderRadius = BorderRadius.all(.circular(12));
  static const largeBorderRadius = BorderRadius.all(.circular(50));

  static final outlineInputBorder = OutlineInputBorder(
    borderRadius: stdBorderRadius,
    borderSide: .none,
  );
}