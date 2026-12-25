import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Supported indicator sizes for [AppLoading].
enum AppLoadingSize {
  small,
  medium,
  large,
}

/// Reusable Material 3 loading indicator for PULSE SKY 2.0.
///
/// Supports inline, embedded (transparent), and full-screen loading layouts
/// while sourcing colors, spacing, and typography from [AppTheme] / [AppColors].
class AppLoading extends StatelessWidget {
  const AppLoading({
    super.key,
    this.size = AppLoadingSize.medium,
    this.message,
    this.color,
    this.isFullScreen = false,
    this.transparentBackground = false,
    this.semanticsLabel,
  });

  /// Size preset for the circular progress indicator.
  final AppLoadingSize size;

  /// Optional status message displayed below the indicator.
  final String? message;

  /// Optional override for the progress indicator color.
  /// Defaults to [ColorScheme.primary].
  final Color? color;

  /// When `true`, renders the indicator centered inside a full-screen layout.
  final bool isFullScreen;

  /// When `true`, uses a transparent background instead of the theme surface.
  final bool transparentBackground;

  /// Optional accessibility label for screen readers.
  final String? semanticsLabel;

  double get _dimension => switch (size) {
        AppLoadingSize.small => 20.0,
        AppLoadingSize.medium => 32.0,
        AppLoadingSize.large => 48.0,
      };

  double get _strokeWidth => switch (size) {
        AppLoadingSize.small => 2.2,
        AppLoadingSize.medium => 3.0,
        AppLoadingSize.large => 3.5,
      };

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final TextTheme textTheme = theme.textTheme;
    final bool isDark = theme.brightness == Brightness.dark;

    final Color indicatorColor = color ?? colorScheme.primary;
    final Color trackColor = indicatorColor.withValues(alpha: 0.16);
    final Color textColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    final String resolvedSemanticsLabel =
        semanticsLabel ?? message ?? 'Loading';

    final Widget indicator = SizedBox(
      width: _dimension,
      height: _dimension,
      child: CircularProgressIndicator(
        strokeWidth: _strokeWidth,
        strokeCap: StrokeCap.round,
        color: indicatorColor,
        backgroundColor: trackColor,
      ),
    );

    final Widget content = Semantics(
      liveRegion: true,
      label: resolvedSemanticsLabel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          indicator,
          if (message != null && message!.isNotEmpty) ...<Widget>[
            SizedBox(
              height: size == AppLoadingSize.small
                  ? AppSpacing.xs
                  : AppSpacing.sm,
            ),
            Text(
              message!,
              textAlign: TextAlign.center,
              style: (size == AppLoadingSize.large
                      ? textTheme.bodyMedium
                      : textTheme.bodySmall)
                  ?.copyWith(color: textColor),
            ),
          ],
        ],
      ),
    );

    if (isFullScreen) {
      return ColoredBox(
        color: transparentBackground
            ? Colors.transparent
            : theme.scaffoldBackgroundColor,
        child: SizedBox.expand(
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: content,
              ),
            ),
          ),
        ),
      );
    }

    if (transparentBackground) {
      return Center(child: content);
    }

    return ColoredBox(
      color: colorScheme.surface,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: content,
        ),
      ),
    );
  }
}
