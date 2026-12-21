import 'package:flutter/material.dart';

import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/l10n.dart';
import '../common/action/app_button.dart';

/// Full-width animated toggle shown at the bottom of a grammar lesson. Unread
/// state: `surfaceContainer` background, outline check icon, "Mark as read"
/// label. Read state: `successContainer` background, `success` border, filled
/// check icon, "Marked as read" label. Animates in 150ms. Reads `context.l10n`
/// internally — the labels are inseparable from the toggle state.
class LessonReadToggle extends StatelessWidget {
  final bool isRead;
  final VoidCallback onTap;

  const LessonReadToggle({
    super.key,
    required this.isRead,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = context.l10n;
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 150),
      tween: Tween<double>(end: isRead ? 1 : 0),
      builder: (context, progress, child) {
        return AppButton(
          label: isRead ? l.lessonMarkedCompleted : l.markLessonAsCompleted,
          onPressed: onTap,
          toggled: isRead,
          fullWidth: true,
          animationDuration: Duration.zero,
          visualDensity: VisualDensity.standard,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.spaceLg,
            vertical: AppDimens.spaceMd,
          ),
          radius: AppDimens.radiusXl,
          backgroundColor: Color.lerp(
            t.surfaceContainer,
            t.successContainer,
            progress,
          ),
          foregroundColor: Color.lerp(t.onSurfaceVariant, t.success, progress),
          side: BorderSide(
            color: t.success.withValues(alpha: progress),
            width: AppDimens.borderWidthSelected,
          ),
          icon: Icon(
            isRead
                ? Icons.check_circle_rounded
                : Icons.check_circle_outline_rounded,
            size: 20,
          ),
          textStyle: AppTextStyles.labelLarge.copyWith(
            fontWeight: FontWeight.w600,
          ),
        );
      },
    );
  }
}
