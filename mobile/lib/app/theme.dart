import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const background = Color(0xFFF7F7F7);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFEBEBEB);
  static const surfaceStrong = Color(0xFFE6E6E6);
  static const primary = Color(0xFF333333);
  static const primaryStrong = Color(0xFF262626);
  static const onPrimary = Color(0xFFFFFFFF);
  static const logo = Color(0xFF404040);
  static const textPrimary = Color(0xFF1A1A1A);
  static const textStrong = Color(0xFF262626);
  static const textLabel = Color(0xFF404040);
  static const textSecondary = Color(0xFF666666);
  static const border = Color(0xFFD1D1D1);
  static const borderStrong = Color(0xFF262626);
}

abstract final class Space {
  static const x2 = 2.0;
  static const x4 = 4.0;
  static const x8 = 8.0;
  static const x12 = 12.0;
  static const x16 = 16.0;
  static const x20 = 20.0;
  static const x24 = 24.0;
  static const tap = 48.0;
}

abstract final class Radii {
  static const pill = BorderRadius.all(Radius.circular(999));
  static const logo = BorderRadius.all(Radius.circular(20));
  static const card = BorderRadius.all(Radius.circular(12));
  static const input = BorderRadius.all(Radius.circular(10));
}

abstract final class Borders {
  static const thin = 1.0;
  static const medium = 1.5;
  static const strong = 2.0;
}

abstract final class AppText {
  static const _bold = FontWeight.w700;
  static const _semiBold = FontWeight.w600;

  static const display = TextStyle(
    fontSize: 26,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _bold,
    color: AppColors.textPrimary,
  );
  static const title = TextStyle(
    fontSize: 22,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _bold,
    color: AppColors.textPrimary,
  );
  static const button = TextStyle(
    fontSize: 16,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _semiBold,
    color: AppColors.onPrimary,
  );
  static const bodyStrong = TextStyle(
    fontSize: 15,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _semiBold,
    color: AppColors.textStrong,
  );
  static const body = TextStyle(
    fontSize: 15,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
  static const link = TextStyle(
    fontSize: 14,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _semiBold,
    color: AppColors.textLabel,
  );
  static const linkMeta = TextStyle(
    fontSize: 14,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
  static const linkStrong = TextStyle(
    fontSize: 14,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _bold,
    color: AppColors.textStrong,
  );
  static const label = TextStyle(
    fontSize: 13,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _semiBold,
    color: AppColors.textLabel,
  );
  static const captionBold = TextStyle(
    fontSize: 12,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _bold,
    color: AppColors.textPrimary,
  );
  static const captionStrong = TextStyle(
    fontSize: 12,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: _semiBold,
    color: AppColors.textPrimary,
  );
  static const caption = TextStyle(
    fontSize: 12,
    height: 1.3,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
}

ThemeData buildTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.background,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: AppColors.primary,
    selectionColor: AppColors.border,
    selectionHandleColor: AppColors.primary,
  ),
);
