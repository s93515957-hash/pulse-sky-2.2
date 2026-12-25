import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';

/// Supported layout modes for [AppErrorWidget].
enum AppErrorLayout {
  compact,
  fullPage,
}

/// Reusable Material 3 error state widget for PULSE SKY 2.0.
///
/// Uses centralized tokens from [AppTheme] / [AppColors], [AppStrings], and
/// [AppButton] with concentric corner geometry and accessible contrast across
/// Light and Dark themes. Never expose raw technical exceptions in [message].
class AppErrorWidget extends StatelessWidget {
  const AppErrorWidget({
    super.key,
    this.title = 'Something went wrong',
    this.message = AppStrings.errorGeneric,
    this.icon = Icons.error_outline_rounded,
    this.onRetry,
    this.retryLabel = AppStrings.actionRetry,
    this.secondaryLabel,
    this.onSecondaryAction,
    this.layout = AppErrorLayout.fullPage,
    this.semanticsLabel,
  });

  /// Short, user-friendly heading describing the error state.
  final String title;

  /// Human-readable explanation of what happened and how to proceed.
  final String message;

  /// Optional icon displayed above the title.
  final IconData? icon;

  /// Optional callback invoked when the retry action is pressed.
  final VoidCallback? onRetry;

  /// Label for the primary retry button.
  final String retryLabel;

  /// Optional label for a secondary action button.
  final String? secondaryLabel;

  /// Optional callback invoked when the secondary action is pressed.
  final VoidCallback? onSecondaryAction;

  /// Layout mode: [AppErrorLayout.compact] for inline cards/sections or
  /// [AppErrorLayout.fullPage] for centered full-screen error states.
  final AppErrorLayout layout;

  /// Optional accessibility label announcing the error to screen readers.
  final String? semanticsLabel;

  bool get _hasSecondaryAction =>
      secondaryLabel != null &&
      secondaryLabel!.isNotEmpty &&
      onSecondaryAction != null;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final TextTheme textTheme = theme.textTheme;
    final bool isDark = theme.brightness == Brightness.dark;

    final Color textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final Color glassFill =
        isDark ? AppColors.darkGlassFill : AppColors.lightGlassFill;
    final Color glassBorder =
        isDark ? AppColors.darkGlassBorder : AppColors.lightGlassBorder;

    final String resolvedSemanticsLabel =
        semanticsLabel ?? '$title. $message';

    if (layout == AppErrorLayout.compact) {
      return Semantics(
        liveRegion: true,
        label: resolvedSemanticsLabel,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: glassFill,
            borderRadius: AppRadii.mdAll,
            border: Border.all(color: glassBorder),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (icon != null) ...<Widget>[
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: AppColors.error.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(
                          AppRadii.md - AppSpacing.xs,
                        ),
                      ),
                      child: Icon(
                        icon,
                        size: 20,
                        color: AppColors.error,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          title,
                          style: textTheme.titleMedium?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        if (message.isNotEmpty) ...<Widget>[
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            message,
                            style: textTheme.bodySmall?.copyWith(
                              color: textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              if (onRetry != null || _hasSecondaryAction) ...<Widget>[
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: <Widget>[
                    if (onRetry != null)
                      AppButton(
                        label: retryLabel,
                        onPressed: onRetry,
                        variant: AppButtonVariant.outlined,
                        height: 48.0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        leadingIcon: const Icon(Icons.refresh_rounded),
                      ),
                    if (_hasSecondaryAction)
                      AppButton(
                        label: secondaryLabel!,
                        onPressed: onSecondaryAction,
                        variant: AppButtonVariant.text,
                        height: 48.0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      );
    }

    return Semantics(
      liveRegion: true,
      label: resolvedSemanticsLabel,
      child: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SizedBox.expand(
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      if (icon != null) ...<Widget>[
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: AppColors.error.withValues(alpha: 0.12),
                            borderRadius: AppRadii.lgAll,
                            border: Border.all(
                              color: AppColors.error.withValues(alpha: 0.24),
                            ),
                          ),
                          child: Icon(
                            icon,
                            size: 30,
                            color: AppColors.error,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: textTheme.headlineSmall?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      if (message.isNotEmpty) ...<Widget>[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            color: textSecondary,
                          ),
                        ),
                      ],
                      if (onRetry != null || _hasSecondaryAction) ...<Widget>[
                        const SizedBox(height: AppSpacing.xl),
                        if (onRetry != null)
                          AppButton(
                            label: retryLabel,
                            onPressed: onRetry,
                            variant: AppButtonVariant.primary,
                            width: double.infinity,
                            leadingIcon: const Icon(Icons.refresh_rounded),
                          ),
                        if (onRetry != null && _hasSecondaryAction)
                          const SizedBox(height: AppSpacing.sm),
                        if (_hasSecondaryAction)
                          AppButton(
                            label: secondaryLabel!,
                            onPressed: onSecondaryAction,
                            variant: AppButtonVariant.secondary,
                            width: double.infinity,
                          ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
