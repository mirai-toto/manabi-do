import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manabi_do/core/theme/app_palette.dart';
import 'package:manabi_do/core/theme/app_theme.dart';
import 'package:manabi_do/data/database/app_database.dart';
import 'package:manabi_do/l10n/app_localizations.dart';
import 'package:manabi_do/presentation/providers/kanji_provider.dart';
import 'package:manabi_do/presentation/providers/vocabulary_provider.dart';
import 'package:manabi_do/presentation/screens/vocabulary/vocabulary_kanji_list.dart';

const Kanji _child = Kanji(
  id: 23376,
  character: '子',
  meaning: 'child',
  onReading: 'シ',
  kunReading: 'こ',
  jlptLevel: 'N5',
  groupIndex: 1,
);

Future<void> _showWord(
  WidgetTester tester,
  String word,
  List<Kanji> taught,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        kanjiForVocabularyProvider(1).overrideWith((ref) async => taught),
        kanjiMeaningProvider(
          _child,
        ).overrideWithValue((meaning: 'child', missingLanguage: null)),
      ],
      child: MaterialApp(
        theme: AppTheme.light(AppPalette.fallback),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: VocabularyKanjiList(vocabularyId: 1, word: word)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('word detail marks untaught kanji without a detail link', (
    tester,
  ) async {
    await _showWord(tester, '椅子', [_child]);

    expect(find.text('WRITTEN WITH'), findsOneWidget);
    expect(find.text('Not in the kanji curriculum'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('椅')).dy,
      lessThan(tester.getTopLeft(find.text('子')).dy),
    );
    final Finder detailLink = find.byWidgetPredicate(
      (widget) => widget is InkWell && widget.onTap != null,
    );
    expect(
      find.ancestor(of: find.text('椅'), matching: detailLink),
      findsNothing,
    );
    expect(
      find.ancestor(of: find.text('子'), matching: detailLink),
      findsOneWidget,
    );
  });

  testWidgets('an entirely untaught spelling still has a section', (
    tester,
  ) async {
    await _showWord(tester, '誰', []);
    expect(find.text('WRITTEN WITH'), findsOneWidget);
    expect(find.text('誰'), findsOneWidget);
    expect(find.text('Not in the kanji curriculum'), findsOneWidget);
  });

  testWidgets('a kana-only word has no kanji section', (tester) async {
    await _showWord(tester, 'かな', []);
    expect(find.text('WRITTEN WITH'), findsNothing);
  });
}
