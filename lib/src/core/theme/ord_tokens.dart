import 'package:flutter/material.dart';

/// v4 visual language: near-black workshop surfaces, a single copper accent,
/// thin borders, dense spacing and tabular figures for every measurement.
abstract final class OrdColors {
  static const background = Color(0xFF0B0C0E);
  static const surface = Color(0xFF141619);
  static const surfaceRaised = Color(0xFF1B1E22);
  static const border = Color(0xFF2A2E33);
  static const borderStrong = Color(0xFF3A3F45);

  static const textPrimary = Color(0xFFE8EAED);
  static const textSecondary = Color(0xFF9AA0A6);
  static const textMuted = Color(0xFF6B7178);

  static const copper = Color(0xFFC07A3E);
  static const copperDim = Color(0xFF7A4C26);

  static const success = Color(0xFF5AA37A);
  static const warning = Color(0xFFD9A13B);
  static const danger = Color(0xFFD4594F);
}

abstract final class OrdSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

abstract final class OrdRadius {
  static const double sm = 4;
  static const double md = 8;
  static const double lg = 12;
}
