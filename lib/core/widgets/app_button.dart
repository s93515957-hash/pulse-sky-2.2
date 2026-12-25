import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Supported visual variants for [AppButton].
enum AppButtonVariant {
  primary,
  secondary,
  outlined,
  text,
}

/// Reusable Material 3 button styled for PULSE SKY 2.0.
///
/// Uses centralized tokens from [AppTheme] / [AppColors] without unnecessary
/// backdrop blur effects so buttons remain crisp, fast, and accessible.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.isDisabled = false,
    this.width,
    this.height = 50.0,
    this.padding,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool isLoading;
  final bool isDisabled;
  final double? width;
  final double height;
  final EdgeInsetsGeometry? padding;

  bool get _isInteractive => !isDisabled && !isLoading && onPressed != null;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color glassFill =
        isDark ? AppColors.darkGlassFill : AppColors.lightGlassFill;
    final Color glassBorder =
        isDark ? AppColors.darkGlassBorder : AppColors.lightGlassBorder;

    final EdgeInsetsGeometry resolvedPadding = padding ??
        const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        );

    final Size minimumSize = Size(width ?? 0, height < 48.0 ? 48.0 : height);

    final Color contentColor = switch (variant) {
      AppButtonVariant.primary => colorScheme.onPrimary,
      AppButtonVariant.secondary => colorScheme.onSurface,
      AppButtonVariant.outlined => colorScheme.onSurface,
      AppButtonVariant.text => colorScheme.secondary,
    };

    final Widget childContent = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              valueColor: AlwaysStoppedAnimation<Color>(
                _isInteractive
                    ? contentColor
                    : colorScheme.onSurface.withValues(alpha: 0.38),
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (leadingIcon != null) ...<Widget>[
                IconTheme.merge(
                  data: IconThemeData(size: 18, color: contentColor),
                  child: leadingIcon!,
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (trailingIcon != null) ...<Widget>[
                const SizedBox(width: AppSpacing.xs),
                IconTheme.merge(
                  data: IconThemeData(size: 18, color: contentColor),
                  child: trailingIcon!,
                ),
              ],
            ],
          );

    final VoidCallback? effectiveOnPressed = _isInteractive ? onPressed : null;

    final Widget button = switch (variant) {
      AppButtonVariant.primary => ElevatedButton(
          onPressed: effectiveOnPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            disabledBackgroundColor:
                colorScheme.onSurface.withValues(alpha: 0.12),
            disabledForegroundColor:
                colorScheme.onSurface.withValues(alpha: 0.38),
            elevation: 0,
            minimumSize: minimumSize,
            padding: resolvedPadding,
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadii.mdAll,
            ),
            textStyle: textTheme.labelLarge,
          ),
          child: childContent,
        ),
      AppButtonVariant.secondary => ElevatedButton(
          onPressed: effectiveOnPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: glassFill,
            foregroundColor: colorScheme.onSurface,
            disabledBackgroundColor:
                colorScheme.onSurface.withValues(alpha: 0.06),
            disabledForegroundColor:
                colorScheme.onSurface.withValues(alpha: 0.38),
            elevation: 0,
            minimumSize: minimumSize,
            padding: resolvedPadding,
            side: BorderSide(color: glassBorder),
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadii.mdAll,
            ),
            textStyle: textTheme.labelLarge,
          ),
          child: childContent,
        ),
      AppButtonVariant.outlined => OutlinedButton(
          onPressed: effectiveOnPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: colorScheme.onSurface,
            disabledForegroundColor:
                colorScheme.onSurface.withValues(alpha: 0.38),
            minimumSize: minimumSize,
            padding: resolvedPadding,
            side: BorderSide(
              color: _isInteractive
                  ? glassBorder
                  : colorScheme.onSurface.withValues(alpha: 0.12),
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadii.mdAll,
            ),
            textStyle: textTheme.labelLarge,
          ),
          child: childContent,
        ),
      AppButtonVariant.text => TextButton(
          onPressed: effectiveOnPressed,
          style: TextButton.styleFrom(
            foregroundColor: colorScheme.secondary,
            disabledForegroundColor:
                colorScheme.onSurface.withValues(alpha: 0.38),
            minimumSize: minimumSize,
            padding: resolvedPadding,
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadii.smAll,
            ),
            textStyle: textTheme.labelLarge,
          ),
          child: childContent,
        ),
    };

    return Semantics(
      button: true,
      enabled: _isInteractive,
      label: isLoading ? '$label, loading' : label,
      child: width != null
          ? SizedBox(
              width: width,
              height: height,
              child: button,
            )
          : ConstrainedBox(
              constraints: BoxConstraints(minHeight: height),
              child: button,
            ),
    );
  }
}
