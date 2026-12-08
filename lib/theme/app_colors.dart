import 'package:flutter/material.dart';

/// Token warna — disalin dari `:root` di mockup-webview/css/style.css
/// (palet "deep forest green").
class C {
  C._();

  // Surfaces
  static const bgBackdrop = Color(0xFFE6E9E3);
  static const bgCanvas = Color(0xFFF3F4F0);
  static const surface = Color(0xFFFDFDFB);
  static const surfaceSubtle = Color(0xFFECEFE9);

  // Ink
  static const ink = Color(0xFF13211A);
  static const inkSecondary = Color(0xFF43524A);
  static const inkMuted = Color(0xFF5C6A62);
  static const border = Color(0xFFE1E5DE);
  static const borderStrong = Color(0xFFC9D1C6);

  // Brand
  static const navy = Color(0xFF163C2B);
  static const accent = Color(0xFF1E5A3F);
  static const accentHover = Color(0xFF164631);
  static const accentSoft = Color(0xFFE5EFE8);
  static const accentBorder = Color(0xFFB8D0BF);
  static const accentInk = Color(0xFF164631);

  // Semantic
  static const ok = Color(0xFF2B7A4B);
  static const okSoft = Color(0xFFE9F4EC);
  static const okInk = Color(0xFF1F5C38);

  static const warn = Color(0xFFB7791F);
  static const warnSoft = Color(0xFFFBF3E4);
  static const warnInk = Color(0xFF7A4E12);

  static const danger = Color(0xFFB42318);
  static const dangerSoft = Color(0xFFFCEFED);
  static const dangerBorder = Color(0xFFF3C4BE);
  static const dangerInk = Color(0xFF8A1C12);

  static const info = Color(0xFF2D6A86);
  static const infoSoft = Color(0xFFEAF2F5);
  static const infoInk = Color(0xFF1F4E63);

  static const white = Color(0xFFFBFCF9);
  static const lineSoft = Color(0x0F13211A); // rgba(19,33,26,.06)
  static const scrim = Color(0xA80C1812); // rgba(12,24,18,.66)
}

/// Radius token.
class R {
  R._();
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 22;
  static const double xl = 28;
  static const double pill = 999;
}

/// Shadow token.
class Sh {
  Sh._();

  static const card = <BoxShadow>[
    BoxShadow(color: Color(0x0A13211A), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(
      color: Color(0x3313211A),
      blurRadius: 28,
      offset: Offset(0, 10),
      spreadRadius: -14,
    ),
  ];

  static const subtle = <BoxShadow>[
    BoxShadow(color: Color(0x0D13211A), blurRadius: 2, offset: Offset(0, 1)),
  ];

  static const nav = <BoxShadow>[
    BoxShadow(
      color: Color(0x4D13211A),
      blurRadius: 30,
      offset: Offset(0, 12),
      spreadRadius: -8,
    ),
  ];

  static const modal = <BoxShadow>[
    BoxShadow(
      color: Color(0x4713211A),
      blurRadius: 60,
      offset: Offset(0, 30),
      spreadRadius: -20,
    ),
  ];
}
