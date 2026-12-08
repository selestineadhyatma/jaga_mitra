import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Helper gaya teks (Plus Jakarta Sans, sama seperti mockup).
class TS {
  TS._();

  static TextStyle s(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
    double? letterSpacing,
    bool tabular = false,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontFeatures: tabular ? const [FontFeature.tabularFigures()] : null,
    );
  }
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: C.accent,
      primary: C.accent,
      surface: C.surface,
    ),
    scaffoldBackgroundColor: C.bgCanvas,
  );

  return base.copyWith(
    textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
      bodyColor: C.ink,
      displayColor: C.ink,
    ),
    splashFactory: InkRipple.splashFactory,
    dividerColor: C.border,
  );
}
