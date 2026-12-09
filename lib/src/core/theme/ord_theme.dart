import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'ord_tokens.dart';

ThemeData buildOrdTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: OrdColors.copper,
    brightness: brightness,
  ).copyWith(
    surface: isDark ? OrdColors.background : const Color(0xFFF6F7F8),
    primary: isDark ? OrdColors.copper : OrdColors.copperDim,
    error: OrdColors.danger,
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    fontFamily: 'Inter',
    visualDensity: VisualDensity.compact,
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: isDark ? OrdColors.textPrimary : const Color(0xFF15171A),
      displayColor: isDark ? OrdColors.textPrimary : const Color(0xFF15171A),
    ),
    dividerTheme: DividerThemeData(
      color: isDark ? OrdColors.border : const Color(0xFFDDE0E3),
      thickness: 1,
      space: 1,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      systemOverlayStyle:
          isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      titleTextStyle: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: isDark ? OrdColors.textPrimary : const Color(0xFF15171A),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isDark ? OrdColors.surface : Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: OrdColors.copper.withValues(alpha: 0.16),
      height: 64,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => base.textTheme.labelSmall?.copyWith(
          letterSpacing: 0.4,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.w400,
          color: states.contains(WidgetState.selected)
              ? (isDark ? OrdColors.copper : OrdColors.copperDim)
              : OrdColors.textSecondary,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 22,
          color: states.contains(WidgetState.selected)
              ? (isDark ? OrdColors.copper : OrdColors.copperDim)
              : OrdColors.textSecondary,
        ),
      ),
    ),
  );
}

/// Tabular figures keep digits from jumping while values update.
const List<FontFeature> kTabularFigures = [FontFeature.tabularFigures()];
