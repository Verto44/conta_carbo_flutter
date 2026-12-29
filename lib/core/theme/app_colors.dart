import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const forest = Color(0xFF173C36);
  static const green = Color(0xFF0B6E5A);
  static const paper = Color(0xFFF6F7F2);
  static const muted = Color(0xFF455B56);
  static const line = Color(0xFF91A39E);

  static const darkBackground = Color(0xFF101B18);
  static const darkSurface = Color(0xFF1B2B26);
  static const darkText = Color(0xFFE5F1EB);
  static const darkMuted = Color(0xFFB4C8BE);
  static const darkPrimary = Color(0xFF79D9B5);
  static const darkLine = Color(0xFF667E72);

  static const lightBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [paper, Color(0xFFE5EFE7)],
  );

  static const darkBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkBackground, Color(0xFF172E25)],
  );
}
