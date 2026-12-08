import 'package:flutter/material.dart';
import 'package:kissable_userapp/packages/resources/src/theme/app_color_theme.dart';

abstract class AppTheme {
  static const kFontFamily = "Poppins";
  static const AppColorTheme _appColorTheme = AppColorTheme(
    failure: Color(0xFFFF3B30),
    success: Color(0xFF33A64C),
    link: Color(0xFF47A0F2),
  );

  static ThemeData getLightTheme() {
    ColorScheme colorScheme = ColorScheme(
      primary: Color(0xFFF45197),
      onPrimary: Color(0xFF323232),
      //19/8/2025
      secondary: Color(0xFFF0F0F0),
      //19/8/2025
      onSecondary: Color(0xFFF9F9F9),
      //19/8/2025
      brightness: Brightness.light,
      error: Color(0xFFEC1E1E),
      onError: Color(0xFFFFFFFF),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF000000),
      shadow: Color(0xFFF1F1F1),
      inversePrimary: Color(0xFF1E1E1E),
      inverseSurface: Color(0xFFAEAEAE),
      onInverseSurface: Color(0xFF555555),
      onTertiary: Color(0xFF4E4E4E),
      //19/8/2025
      outline: Color(0xFF808386),
      //19/8/2025
      onPrimaryFixed: Color(0xFFD4D4D4),
      //19/8/2025
      onPrimaryContainer: Color(0xFFD9D9D9),
      //20/8/2025
      onPrimaryFixedVariant: Color(0xFF585858),//20/8/2025
      onSecondaryContainer: Color(0xFFFFEEF5),//20/8/2025
      onSecondaryFixed: Color(0xFFFFDFED),//20/8/2025
      onSecondaryFixedVariant: Color(0xFFEBEBEB),//20/8/2025
      onErrorContainer: Color(0xFFFBBC05),//20/8/2025
      onSurfaceVariant: Color(0xFF00C486),
      onTertiaryContainer: Color(0xFFB7FFE8),
      onTertiaryFixed: Color(0xFFF97FB5),
      onTertiaryFixedVariant: Color(0xFF383838),
      outlineVariant: Color(0xFFEDEDED),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      primaryColor: colorScheme.primary,
      primaryColorDark: colorScheme.primary,
      primaryColorLight: colorScheme.primary,
      disabledColor: colorScheme.onSurface,
      shadowColor: colorScheme.shadow,
      fontFamily: kFontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: [_appColorTheme],
     /* visualDensity: VisualDensity(
        vertical: VisualDensity.minimumDensity,
        horizontal: VisualDensity.minimumDensity,
      ),*/

      iconTheme: iconThemeData(colorScheme),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStatePropertyAll(colorScheme.primary),
        trackOutlineColor: WidgetStatePropertyAll(colorScheme.surface),
        overlayColor: WidgetStatePropertyAll(colorScheme.surface),

        trackColor: WidgetStatePropertyAll(Color(0xFFE6E6E6)),
      ),
      appBarTheme: AppBarTheme(
        color: colorScheme.primary,
        iconTheme: iconThemeData(colorScheme),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(

      ),
      drawerTheme: DrawerThemeData(
        //scrimColor: colorScheme.primary,
        backgroundColor: colorScheme.primary,
        scrimColor: colorScheme.onTertiary,
        clipBehavior: Clip.hardEdge,
      ),
      inputDecorationTheme: inputDecorationTheme(colorScheme),
      elevatedButtonTheme: elevatedButtonTheme(colorScheme),
      // tabBarTheme: tabBarTheme(colorScheme),
      checkboxTheme: CheckboxThemeData(
        visualDensity: VisualDensity(
          horizontal: VisualDensity.minimumDensity,
          vertical: VisualDensity.minimumDensity,
        ),
        fillColor: WidgetStatePropertyAll(colorScheme.surface),
        side: BorderSide(
          color: colorScheme.onSurface,
          width: 2,
          style: BorderStyle.solid,
        ),
        checkColor: WidgetStatePropertyAll(colorScheme.onSurface),
        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      tabBarTheme: TabBarThemeData(indicatorColor: colorScheme.primary),
      /*     extensions: <ThemeExtension<dynamic>>[
        GradientBackground(
          backgroundGradient: LinearGradient(
            colors: [
              colorScheme.onPrimary,
              colorScheme.primary,
              colorScheme.secondary,
              colorScheme.onSecondary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.5, 0.75, 1.0],
          ),
        )
      ],*/
    );
  }

  static IconThemeData iconThemeData(ColorScheme colorScheme) {
    return IconThemeData(color: colorScheme.surface);
  }

  static InputDecorationTheme inputDecorationTheme(ColorScheme colorScheme) {
    var textStyle = TextStyle(
      fontWeight: FontWeight.w400,
      fontFamily: kFontFamily,
      color: colorScheme.inversePrimary,
    );

    return InputDecorationTheme(
      hintStyle: textStyle.copyWith(
        color: colorScheme.inverseSurface,
        fontSize: 10,
        height: 1.0,
        fontWeight: FontWeight.w400,
      ),
      errorStyle: textStyle.copyWith(
        color: colorScheme.error,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),

      // errorMaxLines: 3,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.onInverseSurface, width: 0.5),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.onInverseSurface, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.onInverseSurface, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.onInverseSurface, width: 0.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.onInverseSurface, width: 0.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.error, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      fillColor: colorScheme.surface,
      filled: true,
    );
  }

  static ElevatedButtonThemeData elevatedButtonTheme(ColorScheme colorScheme) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.all(16),
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: kFontFamily,
          color: colorScheme.inversePrimary,
        ),
      ),
    );
  }

  static TabBarTheme tabBarTheme(ColorScheme colorScheme) {
    var labelStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: kFontFamily,
      color: colorScheme.surface,
    );
    return TabBarTheme(
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        // gradient: AppGradients.of(context).enabledButton,
        color: colorScheme.primary,
        borderRadius: BorderRadius.circular(5.14),
      ),
      labelStyle: labelStyle,
      unselectedLabelStyle: labelStyle.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 16,
        fontFamily: kFontFamily,
      ),
      labelColor: colorScheme.onPrimary,
      unselectedLabelColor: colorScheme.surfaceTint,
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      dividerColor: Colors.transparent,
    );
  }
}
