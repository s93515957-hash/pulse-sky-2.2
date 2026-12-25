import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'app_button.dart';

/// Supported layout modes for [AppEmptyState].
enum AppEmptyLayout {
  compact,
  fullPage,
}

/// Reusable Material 3 empty state widget for PULSE SKY 2.0.
///
/// Uses centralized tokens from [AppTheme] / [AppColors] and [AppButton]
/// with concentric corner geometry and accessible contrast across Light and
/// Dark themes.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    this.description,
    this.icon = Icons.inbox_outlined,
    this.illustration,
    this.customContent,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.layout = AppEmptyLayout.fullPage,
    this.semanticsLabel,
  });

  /// Short, user-friendly heading describing the empty state.
  final String title;

  /// Optional supporting description explaining what to do next.
  final String? description;

  /// Optional icon displayed when [illustration] is not provided.
  final IconData? icon;

  /// Optional custom illustration widget (e.g., an icon badge or local asset).
  /// Takes precedence over [icon] when provided.
  final Widget? illustration;

  /// Optional custom content rendered below the title/description and above
  /// the action buttons.
  final Widget? customContent;

  /// Optional label for the primary action button.
  final String? primaryActionLabel;

  /// Optional callback invoked when the primary action button is pressed.
  final VoidCallback? onPrimaryAction;

  /// Optional label for a secondary action button.
  final String? secondaryActionLabel;

  /// Optional callback invoked when the secondary action button is pressed.
  final VoidCallback? onSecondaryAction;

  /// Layout mode: [AppEmptyLayout.compact] for inline cards/sections or
  /// [AppEmptyLayout.fullPage] for centered full-screen empty states.
  final AppEmptyLayout layout;

  /// Optional accessibility label for screen readers.
  final String? semanticsLabel;

  bool get _hasPrimaryAction =>
      primaryActionLabel != null &&
      primaryActionLabel!.isNotEmpty &&
      onPrimaryAction != null;

  bool get _hasSecondaryAction =>
      secondaryActionLabel != null &&
      secondaryActionLabel!.isNotEmpty &&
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

    final String resolvedSemanticsLabel = semanticsLabel ??
        (description != null && description!.isNotEmpty
            ? '$title. $description'
            : title);

    if (layout == AppEmptyLayout.compact) {
      return Semantics(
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
                  if (illustration != null) ...<Widget>[
                    illustration!,
                    const SizedBox(width: AppSpacing.sm),
                  ] else if (icon != null) ...<Widget>[
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(
                          AppRadii.md - AppSpacing.xs,
                        ),
                      ),
                      child: Icon(
                        icon,
                        size: 20,
                        color: colorScheme.primary,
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
                        if (description != null &&
                            description!.isNotEmpty) ...<Widget>[
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            description!,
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
              if (customContent != null) ...<Widget>[
                const SizedBox(height: AppSpacing.sm),
                customContent!,
              ],
              if (_hasPrimaryAction || _hasSecondaryAction) ...<Widget>[
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: <Widget>[
                    if (_hasPrimaryAction)
                      AppButton(
                        label: primaryActionLabel!,
                        onPressed: onPrimaryAction,
                        variant: AppButtonVariant.outlined,
                        height: 48.0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                      ),
                    if (_hasSecondaryAction)
                      AppButton(
                        label: secondaryActionLabel!,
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
      label: resolvedSemanticsLabel,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                if (illustration != null) ...<Widget>[
                  illustration!,
                  const SizedBox(height: AppSpacing.lg),
                ] else if (icon != null) ...<Widget>[
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.12),
                      borderRadius: AppRadii.lgAll,
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.24),
                      ),
                    ),
                    child: Icon(
                      icon,
                      size: 30,
                      color: colorScheme.primary,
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
                if (description != null && description!.isNotEmpty) ...<Widget>[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    description!,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: textSecondary,
                    ),
                  ),
                ],
                if (customContent != null) ...<Widget>[
                  const SizedBox(height: AppSpacing.lg),
                  customContent!,
                ],
                if (_hasPrimaryAction || _hasSecondaryAction) ...<Widget>[
                  const SizedBox(height: AppSpacing.xl),
                  if (_hasPrimaryAction)
                    AppButton(
                      label: primaryActionLabel!,
                      onPressed: onPrimaryAction,
                      variant: AppButtonVariant.primary,
                      width: double.infinity,
                    ),
                  if (_hasPrimaryAction && _hasSecondaryAction)
                    const SizedBox(height: AppSpacing.sm),
                  if (_hasSecondaryAction)
                    AppButton(
                      label: secondaryActionLabel!,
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
    );
  }
}
