import 'package:flutter/material.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_tokens.dart';

/// The outlined and text variants sit tighter than the filled ones, so they
/// carry their own padding. Only this button uses these numbers.
abstract final class _Dimens {
  static const double compactPaddingV = 10;
  static const double compactPaddingH = 22;
}

enum AppButtonVariant { filled, tonal, outlined, text, danger }

enum AppButtonSize { regular, small }

/// Themed filled/outlined button with consistent padding and style: the one
/// button engine.
///
/// A second button widget is justified only when the affordance differs (a
/// chip toggles, a bare icon has no button shape); a missing knob means adding
/// a parameter here, however small the new widget would look. Content comes in
/// typed slots ([label], [subtitle], [icon]), never a generic `child`: a button
/// that can hold anything guarantees nothing. Dialog actions, icon-only taps
/// and floating action buttons stay plain Material.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool fullWidth;
  final Widget? icon;

  /// A second line under [label], for what pressing this would do — the SRS
  /// interval a grade would schedule, say.
  final String? subtitle;

  /// Accessibility state, mirroring [SemanticsProperties]. Both are
  /// semantics-only: neither changes how the button looks, so a caller that
  /// wants a ring passes [side]. `null` means the button has no such state.
  ///
  /// [selected] is one choice among siblings, announced as selected. [toggled]
  /// is a single on/off control, announced as "on" or "off".
  final bool? selected;
  final bool? toggled;

  // Overrides. The variant and size below cover the common cases; a caller
  // that wants a different look states it here rather than growing a variant.
  final Color? backgroundColor;
  final Color? foregroundColor;
  final BorderSide? side;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;

  /// Set to zero when the caller already animates the style values.
  final Duration? animationDuration;

  /// Material shrinks a button's padding by the platform's density adjustment,
  /// so the same [padding] yields a shorter button on desktop than on mobile.
  /// Pass [VisualDensity.standard] when the height has to match everywhere.
  final VisualDensity? visualDensity;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.size = AppButtonSize.regular,
    this.fullWidth = false,
    this.icon,
    this.subtitle,
    this.selected,
    this.toggled,
    this.backgroundColor,
    this.foregroundColor,
    this.side,
    this.radius,
    this.padding,
    this.textStyle,
    this.animationDuration,
    this.visualDensity,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;

    final bgColor =
        backgroundColor ??
        switch (variant) {
          AppButtonVariant.filled => t.primary,
          AppButtonVariant.tonal => t.primaryContainer,
          AppButtonVariant.outlined => Colors.transparent,
          AppButtonVariant.text => Colors.transparent,
          AppButtonVariant.danger => t.error,
        };

    final fgColor =
        foregroundColor ??
        switch (variant) {
          AppButtonVariant.filled => t.onPrimary,
          AppButtonVariant.tonal => t.onPrimaryContainer,
          AppButtonVariant.outlined => t.primary,
          AppButtonVariant.text => t.primary,
          AppButtonVariant.danger => t.cardBackground,
        };

    final borderSide =
        side ??
        switch (variant) {
          AppButtonVariant.outlined => BorderSide(
            color: t.primary,
            width: AppDimens.borderWidthInteractive,
          ),
          _ => BorderSide.none,
        };

    final resolvedPadding =
        padding ??
        switch (size) {
          AppButtonSize.small => const EdgeInsets.symmetric(
            horizontal: AppDimens.spaceMd,
            vertical: AppDimens.spaceSm,
          ),
          AppButtonSize.regular =>
            (variant == AppButtonVariant.outlined ||
                    variant == AppButtonVariant.text)
                ? const EdgeInsets.symmetric(
                    horizontal: _Dimens.compactPaddingH,
                    vertical: _Dimens.compactPaddingV,
                  )
                : const EdgeInsets.symmetric(
                    horizontal: AppDimens.spaceLg,
                    vertical: AppDimens.buttonPaddingV,
                  ),
        };

    final button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        disabledBackgroundColor: variant == AppButtonVariant.text
            ? Colors.transparent
            : null,
        foregroundColor: fgColor,
        overlayColor:
            (variant == AppButtonVariant.outlined ||
                variant == AppButtonVariant.text)
            ? t.primary.withValues(alpha: 0.08)
            : null,
        elevation: 0,
        animationDuration: animationDuration,
        padding: resolvedPadding,
        visualDensity: visualDensity,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius ?? AppDimens.radiusPill),
          side: borderSide,
        ),
        textStyle:
            textStyle ??
            AppTextStyles.labelLarge.copyWith(
              fontSize: size == AppButtonSize.small
                  ? AppTextStyles.labelSmall.fontSize
                  : AppTextStyles.labelLarge.fontSize,
            ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: AppDimens.spaceSm),
          ],
          Flexible(child: _body(fgColor)),
        ],
      ),
    );

    final sized = fullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;

    // Only annotate when the caller says this button has such a state.
    // `Semantics(selected: false)` on an ordinary button announces
    // "not selected", which is noise.
    if (selected == null && toggled == null) return sized;
    return Semantics(selected: selected, toggled: toggled, child: sized);
  }

  /// The label, with [subtitle] stacked underneath when there is one.
  Widget _body(Color fgColor) {
    final labelText = Text(
      label,
      textAlign: TextAlign.center,
      overflow: TextOverflow.ellipsis,
    );
    if (subtitle == null) return labelText;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        labelText,
        Text(
          subtitle!,
          textAlign: TextAlign.center,
          style: AppTextStyles.labelSmall.copyWith(
            color: fgColor.withValues(alpha: 0.75),
          ),
        ),
      ],
    );
  }
}
