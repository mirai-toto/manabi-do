import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manabi_do/core/theme/app_palette.dart';
import 'package:manabi_do/core/theme/app_theme.dart';
import 'package:manabi_do/core/theme/app_tokens.dart';
import 'package:manabi_do/l10n/app_localizations.dart';
import 'package:manabi_do/presentation/widgets/common/action/app_button.dart';
import 'package:manabi_do/presentation/widgets/grammar/lesson_read_toggle.dart';

void main() {
  testWidgets('lesson read toggle animates its button colors in 150 ms', (
    tester,
  ) async {
    bool isRead = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(AppPalette.fallback),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => LessonReadToggle(
              isRead: isRead,
              onTap: () => setState(() => isRead = !isRead),
            ),
          ),
        ),
      ),
    );

    final Finder toggle = find.byType(AppButton);
    final AppTokens tokens = tester.element(toggle).tokens;
    expect(
      tester.widget<AppButton>(toggle).backgroundColor,
      tokens.surfaceContainer,
    );

    await tester.tap(toggle);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 75));

    final AppButton halfway = tester.widget<AppButton>(toggle);
    expect(halfway.toggled, isTrue);
    expect(halfway.animationDuration, Duration.zero);
    expect(
      halfway.backgroundColor,
      Color.lerp(tokens.surfaceContainer, tokens.successContainer, 0.5),
    );
    expect(
      halfway.foregroundColor,
      Color.lerp(tokens.onSurfaceVariant, tokens.success, 0.5),
    );
    expect(halfway.side?.color, tokens.success.withValues(alpha: 0.5));

    await tester.pump(const Duration(milliseconds: 75));
    expect(
      tester.widget<AppButton>(toggle).backgroundColor,
      tokens.successContainer,
    );

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    final AppButton unread = tester.widget<AppButton>(toggle);
    expect(unread.toggled, isFalse);
    expect(unread.backgroundColor, tokens.surfaceContainer);
  });
}
