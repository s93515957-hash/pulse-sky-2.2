import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

/// Reusable Material 3 text input field styled for PULSE SKY 2.0.
///
/// Uses centralized tokens from [AppTheme] / [AppColors] without unnecessary
/// backdrop blur effects so inputs remain crisp, fast, and accessible across
/// both Light and Dark themes.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.isPassword = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.textCapitalization = TextCapitalization.none,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.autovalidateMode,
    this.initialValue,
    this.autofillHints,
  }) : assert(
          controller == null || initialValue == null,
          'Cannot provide both a controller and an initialValue.',
        ),
        assert(
          !isPassword || maxLines == 1,
          'Password fields must have maxLines equal to 1.',
        );

  final String? label;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool isPassword;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool autofocus;
  final bool autocorrect;
  final bool enableSuggestions;
  final TextCapitalization textCapitalization;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;
  final AutovalidateMode? autovalidateMode;
  final String? initialValue;
  final Iterable<String>? autofillHints;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPassword != widget.isPassword) {
      _obscureText = widget.isPassword;
    }
  }

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final TextTheme textTheme = theme.textTheme;
    final bool isDark = theme.brightness == Brightness.dark;

    final Color glassFill =
        isDark ? AppColors.darkGlassFill : AppColors.lightGlassFill;
    final Color glassBorder =
        isDark ? AppColors.darkGlassBorder : AppColors.lightGlassBorder;
    final Color textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    final Color disabledFill = colorScheme.onSurface.withValues(alpha: 0.04);
    final Color disabledBorder = colorScheme.onSurface.withValues(alpha: 0.12);
    final Color iconColor = widget.enabled
        ? textSecondary
        : colorScheme.onSurface.withValues(alpha: 0.38);

    final Widget? effectiveSuffixIcon = widget.isPassword
        ? Semantics(
            button: true,
            label: _obscureText ? 'Show password' : 'Hide password',
            child: IconButton(
              onPressed: widget.enabled ? _toggleVisibility : null,
              tooltip: _obscureText ? 'Show password' : 'Hide password',
              constraints: const BoxConstraints(
                minWidth: 48,
                minHeight: 48,
              ),
              icon: Icon(
                _obscureText
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 20,
                color: iconColor,
              ),
            ),
          )
        : widget.suffixIcon != null
            ? IconTheme.merge(
                data: IconThemeData(size: 20, color: iconColor),
                child: widget.suffixIcon!,
              )
            : null;

    final Widget? effectivePrefixIcon = widget.prefixIcon != null
        ? IconTheme.merge(
            data: IconThemeData(size: 20, color: iconColor),
            child: widget.prefixIcon!,
          )
        : null;

    final bool isMultiline = (widget.maxLines == null) ||
        (widget.maxLines != null && widget.maxLines! > 1);

    final TextInputType? resolvedKeyboardType = widget.keyboardType ??
        (isMultiline
            ? TextInputType.multiline
            : (widget.isPassword ? TextInputType.visiblePassword : null));

    return TextFormField(
      controller: widget.controller,
      initialValue: widget.initialValue,
      focusNode: widget.focusNode,
      keyboardType: resolvedKeyboardType,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      obscureText: widget.isPassword && _obscureText,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      minLines: widget.isPassword ? 1 : widget.minLines,
      maxLength: widget.maxLength,
      autofocus: widget.autofocus,
      autocorrect: widget.isPassword ? false : widget.autocorrect,
      enableSuggestions: widget.isPassword ? false : widget.enableSuggestions,
      textCapitalization: widget.textCapitalization,
      autofillHints: widget.autofillHints,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      onTap: widget.onTap,
      autovalidateMode: widget.autovalidateMode,
      style: textTheme.bodyLarge?.copyWith(
        color: widget.enabled
            ? colorScheme.onSurface
            : colorScheme.onSurface.withValues(alpha: 0.38),
      ),
      cursorColor: colorScheme.primary,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hintText,
        helperText: widget.helperText,
        errorText: widget.errorText,
        prefixIcon: effectivePrefixIcon,
        suffixIcon: effectiveSuffixIcon,
        filled: true,
        fillColor: widget.enabled ? glassFill : disabledFill,
        alignLabelWithHint: isMultiline,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(color: textSecondary),
        floatingLabelStyle: textTheme.labelMedium?.copyWith(
          color: widget.errorText != null
              ? AppColors.error
              : colorScheme.primary,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: textSecondary.withValues(alpha: 0.8),
        ),
        helperStyle: textTheme.bodySmall?.copyWith(color: textSecondary),
        errorStyle: textTheme.bodySmall?.copyWith(color: AppColors.error),
        border: OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: glassBorder),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: disabledBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
    );
  }
}
