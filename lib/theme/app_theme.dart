import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final colors = ColorScheme.fromSeed(
      seedColor: AppColors.teal,
      primary: AppColors.teal,
      onPrimary: AppColors.white,
      secondary: AppColors.gold,
      onSecondary: AppColors.deepTeal,
      surface: AppColors.white,
      onSurface: AppColors.deepTeal,
      error: AppColors.danger,
    );

    return ThemeData(
      colorScheme: colors,
      visualDensity: VisualDensity.standard,
      fontFamily: AppText.fontFamily,
      scaffoldBackgroundColor: AppColors.white,
      textTheme:
          const TextTheme(
            bodyLarge: AppText.body,
            bodyMedium: AppText.body,
            bodySmall: AppText.small,
            titleLarge: AppText.pageTitle,
            titleMedium: AppText.section,
            labelLarge: AppText.bodyBold,
          ).apply(
            fontFamily: AppText.fontFamily,
            bodyColor: AppColors.deepTeal,
            displayColor: AppColors.deepTeal,
          ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.teal,
        selectionColor: AppColors.softGreen,
        selectionHandleColor: AppColors.teal,
      ),
      checkboxTheme: CheckboxThemeData(
        side: const BorderSide(color: AppColors.greyText, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: AppColors.overlay,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }
}
