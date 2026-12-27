import 'dart:ui';
import 'package:flutter/material.dart';

/// Locked UI/UX contract for PULSE SKY 2.0 (Home=0, Run=1, Chat=2, Music=3).
class PulseSkyRoutes {
  static const String shell = '/';
  static const String home = '/home';
  static const String run = '/run';
  static const String chat = '/chat';
  static const String music = '/music';
  static const String qr = '/qr';
}

class LiquidGlassTokens {
  // Adaptive dark/light Liquid Glass accents
  static const Color skyCyan = Color(0xFF38BDF8);
  static const Color pulseViolet = Color(0xFF818CF8);
  static const Color badmoshAmber = Color(0xFFF59E0B);

  // Dark glass surfaces
  static const Color darkBgTop = Color(0xFF070B14);
  static const Color darkBgBottom = Color(0xFF0F172A);
  static const Color darkGlassFill = Color(0x26FFFFFF);
  static const Color darkGlassBorder = Color(0x38FFFFFF);

  // Light glass surfaces
  static const Color lightBgTop = Color(0xFFF4F8FF);
  static const Color lightBgBottom = Color(0xFFE2ECFA);
  static const Color lightGlassFill = Color(0x99FFFFFF);
  static const Color lightGlassBorder = Color(0xB8FFFFFF);

  static const double capsuleRadius = 999;
  static const double cardRadius = 24;
  static const double blurSigma = 18;
}

class LiquidGlassTheme {
  static ThemeData dark() {
    const scheme = ColorScheme.dark(
      primary: LiquidGlassTokens.skyCyan,
      secondary: LiquidGlassTokens.pulseViolet,
      tertiary: LiquidGlassTokens.badmoshAmber,
      surface: LiquidGlassTokens.darkBgBottom,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: LiquidGlassTokens.darkBgTop,
      fontFamily: 'Roboto',
    );
  }

  static ThemeData light() {
    const scheme = ColorScheme.light(
      primary: Color(0xFF0284C7),
      secondary: Color(0xFF4F46E5),
      tertiary: LiquidGlassTokens.badmoshAmber,
      surface: LiquidGlassTokens.lightBgBottom,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: LiquidGlassTokens.lightBgTop,
      fontFamily: 'Roboto',
    );
  }
}

class LiquidGlassSurface extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;

  const LiquidGlassSurface({
    super.key,
    required this.child,
    this.radius = LiquidGlassTokens.cardRadius,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: LiquidGlassTokens.blurSigma,
          sigmaY: LiquidGlassTokens.blurSigma,
        ),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: isDark
                ? LiquidGlassTokens.darkGlassFill
                : LiquidGlassTokens.lightGlassFill,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: isDark
                  ? LiquidGlassTokens.darkGlassBorder
                  : LiquidGlassTokens.lightGlassBorder,
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
