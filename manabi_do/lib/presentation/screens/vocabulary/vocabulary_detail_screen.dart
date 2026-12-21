import '../../../core/providers/locale_provider.dart';
import '../../../core/text/sentence_language.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vocabulary_level.dart';
import '../../../data/database/app_database.dart';
import '../../../l10n/vocabulary_level_label.dart';
import '../../../l10n/l10n.dart';
import '../../../l10n/pos_label.dart';
import '../../providers/vocabulary_provider.dart';
import '../../widgets/widgets.dart';
import '../detail_navigation.dart';
import 'vocabulary_kanji_list.dart';

/// Everything the app knows about one word.
///
/// The counterpart of `KanjiDetailScreen`. Until now a word had no screen of
/// its own: a learner could reach 食事 from 食 and had nowhere to go from 食事.
class VocabularyDetailScreen extends ConsumerWidget {
  final VocabularyEntry entry;
  const VocabularyDetailScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final color = vocabularyLevelColor(entry.vocabularyLevel, context.tokens);
    final String meaning = ref.watch(vocabularyMeaningProvider(entry)).meaning;

    return Scaffold(
      backgroundColor: t.surface,
      appBar: AppBar(
        backgroundColor: t.surface,
        foregroundColor: t.onSurface,
        elevation: 0,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppDimens.screenMaxWidth),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppDimens.spaceMd,
              0,
              AppDimens.spaceMd,
              AppDimens.spaceLg,
            ),
            children: [
              _Hero(entry: entry, color: color),
              const SizedBox(height: AppDimens.spaceMd),
              _Meanings(entry: entry, fallback: meaning),
              const SizedBox(height: AppDimens.spaceMd),
              VocabularyKanjiList(vocabularyId: entry.id, word: entry.word),
              const SizedBox(height: AppDimens.spaceMd),
              _Sentences(entry: entry, color: color),
            ],
          ),
        ),
      ),
    );
  }
}

/// The word itself, read aloud, with what it is and how far into Japanese it
/// sits.
class _Hero extends StatelessWidget {
  final VocabularyEntry entry;
  final Color color;
  const _Hero({required this.entry, required this.color});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: JapaneseText(
                word: entry.word,
                reading: entry.reading,
                style: AppTextStyles.jpLarge.copyWith(color: t.onSurface),
                rubyStyle: AppTextStyles.jpFurigana.copyWith(
                  color: t.onSurfaceVariant,
                ),
              ),
            ),
            SpeakButton(text: entry.word, color: t.onSurfaceVariant),
          ],
        ),
        const SizedBox(height: AppDimens.spaceSm),
        Wrap(
          spacing: AppDimens.spaceSm,
          runSpacing: AppDimens.spaceXs,
          children: [
            PillBadge(
              label: posLabel(entry.partOfSpeech, context),
              color: t.onSurfaceVariant,
              background: t.onSurfaceVariant.withValues(alpha: 0.1),
              textStyle: AppTextStyles.labelSmall,
            ),
            PillBadge(
              label: vocabularyLevelLabel(entry.vocabularyLevel, context),
              color: onVocabularyLevelColor(
                entry.vocabularyLevel,
                context.tokens,
              ),
              background: color,
              textStyle: AppTextStyles.labelSmall,
            ),
          ],
        ),
      ],
    );
  }
}

class _Sentences extends ConsumerWidget {
  final VocabularyEntry entry;
  final Color color;
  const _Sentences({required this.entry, required this.color});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rows =
        ref.watch(vocabularySentencesProvider(entry.id)).asData?.value ??
        const <(Sentence, ({String locale, String text})?)>[];
    if (rows.isEmpty) return const SizedBox.shrink();
    final t = context.tokens;
    final readerLocale = ref.watch(localeProvider).languageCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(context.l10n.exampleSentences),
        const SizedBox(height: AppDimens.spaceSm),
        CardContainer(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.spaceMd,
            vertical: AppDimens.spaceXs,
          ),
          child: Column(
            children: [
              for (final (index, row) in rows.indexed) ...[
                if (index > 0)
                  Divider(height: 1, thickness: 1, color: t.outlineVariant),
                // The whole row opens the sentence on its own screen, which
                // reads it aloud, copies it and lists every kanji in it.
                InkWell(
                  onTap: () => openSentenceDetail(
                    context,
                    sentence: row.$1,
                    translation: row.$2?.text,
                    translationMissingLanguage: missingLanguageForSentence(
                      row.$2?.locale,
                      readerLocale,
                    ),
                    highlight: entry.word,
                    highlightColor: color,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppDimens.spaceSm,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          // The annotated form, not the plain one. Every
                          // sentence in the database carries furigana in
                          // `{漢字|かんじ}` form, and passing `japanese` meant
                          // the readings were there and simply never drawn.
                          child: JapaneseSentence(
                            sentence: row.$1.furigana ?? row.$1.japanese,
                            highlight: entry.word,
                            highlightColor: color,
                            translation: row.$2?.text,
                            missingLanguage: missingLanguageForSentence(
                              row.$2?.locale,
                              readerLocale,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppDimens.spaceSm),
                        SpeakButton(
                          text: row.$1.japanese,
                          color: t.onSurfaceVariant,
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: t.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// A word's meanings, one numbered row per sense.
///
/// JMdict groups glosses into senses and the pipeline used to join every one of
/// them with "; ": 824 characters for する, 37 glosses from 17 unrelated senses
/// with nothing to mark the seams. These rows are JMdict's own grouping, its
/// own usage notes and its own per-sense transitivity, none of it inferred.
///
/// A word with one sense shows no number — there is nothing to enumerate — and
/// a word whose senses never reached the database falls back to the joined
/// string, so the screen degrades instead of emptying.
class _Meanings extends ConsumerWidget {
  final VocabularyEntry entry;
  final String fallback;

  const _Meanings({required this.entry, required this.fallback});

  /// How many senses to show before the rest go behind a tap. Six covers all
  /// but 1% of words outright; する has seventeen and はい twenty.
  static const int _shown = 6;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = context.l10n;
    final meanings =
        ref.watch(vocabularySensesProvider(entry.id)).asData?.value ??
        (own: const <VocabularySense>[], english: const <VocabularySense>[]);
    final List<VocabularySense> senses = meanings.own.isEmpty
        ? meanings.english
        : meanings.own;
    // English shown under the reader's own meanings, not instead of them:
    // their language collapsed a sense list into one line.
    final List<VocabularySense> alsoEnglish = meanings.own.isEmpty
        ? const <VocabularySense>[]
        : meanings.english;
    final Map<String, SenseLabelText> labels =
        ref.watch(senseLabelsProvider).asData?.value ??
        const <String, SenseLabelText>{};

    final readerLocale = ref.watch(localeProvider).languageCode;
    final String? language = readerLanguageName(readerLocale);
    // JMdict has French for 72% of these words and German for 95%, so the
    // rest arrive in English. The senses say which language they are in.
    final String? missingLanguage = senses.isEmpty
        ? null
        : senses.first.locale == readerLocale
        ? null
        : language;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SectionLabel(l.meaning),
            if (missingLanguage != null) ...[
              const SizedBox(width: AppDimens.spaceXs),
              TranslationFallbackInfo(language: missingLanguage),
            ],
            const Spacer(),
            if (senses.length > 1)
              Text(
                l.nMeanings(senses.length),
                style: AppTextStyles.labelSmall.copyWith(
                  color: t.onSurfaceVariant,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppDimens.spaceSm),
        if (senses.isEmpty)
          CardContainer(
            padding: const EdgeInsets.all(AppDimens.spaceMd),
            child: Text(
              fallback,
              style: AppTextStyles.body.copyWith(color: t.onSurface),
            ),
          )
        else
          _SenseList(senses: senses, labels: labels, limit: _shown),
        if (alsoEnglish.isNotEmpty && language != null) ...[
          const SizedBox(height: AppDimens.spaceMd),
          Row(
            children: [
              SectionLabel(l.meaningsInEnglish),
              const SizedBox(width: AppDimens.spaceXs),
              TranslationFallbackInfo(
                language: language,
                message: l.translationCoarseNotice(language),
              ),
              const Spacer(),
              Text(
                l.nMeanings(alsoEnglish.length),
                style: AppTextStyles.labelSmall.copyWith(
                  color: t.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.spaceSm),
          _SenseList(senses: alsoEnglish, labels: labels, limit: _shown),
        ],
      ],
    );
  }
}

class _SenseList extends StatefulWidget {
  final List<VocabularySense> senses;

  /// Label texts by code, from `sense_labels`.
  final Map<String, SenseLabelText> labels;
  final int limit;

  const _SenseList({
    required this.senses,
    required this.labels,
    required this.limit,
  });

  @override
  State<_SenseList> createState() => _SenseListState();
}

class _SenseListState extends State<_SenseList> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = context.l10n;
    final senses = widget.senses;
    final hidden = senses.length - widget.limit;
    final visible = _all || hidden <= 0
        ? senses
        : senses.take(widget.limit).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CardContainer(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (int i = 0; i < visible.length; i++) ...[
                if (i > 0)
                  Divider(height: 1, thickness: 1, color: t.outlineVariant),
                _SenseRow(
                  sense: visible[i],
                  labels: [
                    for (final code in visible[i].labels.split(','))
                      if (code.isNotEmpty)
                        widget.labels[code] ?? (short: code, name: code),
                  ],
                  numbered: senses.length > 1,
                ),
              ],
            ],
          ),
        ),
        if (hidden > 0 && !_all) ...[
          const SizedBox(height: AppDimens.spaceSm),
          AppButton(
            label: l.showNMoreMeanings(hidden),
            onPressed: () => setState(() => _all = true),
            fullWidth: true,
            backgroundColor: t.cardBackground,
            foregroundColor: t.primary,
            side: BorderSide(color: t.outlineVariant),
            radius: AppDimens.radiusMd,
          ),
        ],
      ],
    );
  }
}

/// Longest note still shown as pills. Above this it is a sentence, not a
/// pattern: the shortest of JMdict's explanatory notes runs past 40 characters
/// and the longest to 147.
const int _maxPatternLength = 32;

/// Widest the label column may grow, so a long abbreviation ("video games")
/// cannot squeeze the glosses.
const double _kLabelsMaxWidth = 120;

class _SenseRow extends StatelessWidget {
  final VocabularySense sense;

  /// The sense's labels as the reader reads them: "trans.", "coll.", each
  /// with the name a press shows.
  final List<SenseLabelText> labels;
  final bool numbered;

  const _SenseRow({
    required this.sense,
    required this.labels,
    required this.numbered,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    // JMdict writes two kinds of note in the same field. Short ones are
    // patterns — "as 〜にする" — and read as tags. Others are whole sentences
    // of explanation, up to 147 characters, and a pill is the wrong shape for
    // those: splitting them on commas makes fragments, and a pill sized to
    // hold one overflows the row.
    final String note = sense.note.trim();
    final bool isPattern = note.isNotEmpty && note.length <= _maxPatternLength;
    final patterns = isPattern
        ? note
              .replaceFirst(RegExp(r'^as '), '')
              .split(',')
              .map((p) => p.trim())
              .where((p) => p.isNotEmpty)
              .toList()
        : const <String>[];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.spaceMd,
        vertical: AppDimens.spaceCozy,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (numbered) ...[
            SizedBox(
              width: 18,
              child: Text(
                '${sense.position}',
                textAlign: TextAlign.right,
                style: AppTextStyles.labelSmall.copyWith(
                  color: t.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: AppDimens.spaceSnug),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sense.glosses,
                  style: AppTextStyles.bodySmall.copyWith(color: t.onSurface),
                ),
                if (!isPattern && note.isNotEmpty) ...[
                  const SizedBox(height: AppDimens.spaceTight),
                  Text(
                    note,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: t.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                if (patterns.isNotEmpty) ...[
                  const SizedBox(height: AppDimens.spaceTight),
                  Wrap(
                    spacing: AppDimens.spaceXs,
                    runSpacing: AppDimens.spaceXs,
                    children: [
                      for (final pattern in patterns)
                        PillBadge(
                          label: pattern,
                          color: t.onSurfaceVariant,
                          background: t.surfaceVariant,
                          textStyle: AppTextStyles.labelSmall,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (labels.isNotEmpty) ...[
            const SizedBox(width: AppDimens.spaceSm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _kLabelsMaxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: AppDimens.spaceXs,
                children: [
                  // The abbreviation keeps the column narrow; a press
                  // spells it out, as "intr." means nothing to a beginner.
                  for (final label in labels)
                    Tooltip(
                      message: label.name,
                      triggerMode: TooltipTriggerMode.tap,
                      child: PillBadge(
                        label: label.short,
                        color: t.onPrimaryContainer,
                        background: t.primaryContainer,
                        textStyle: AppTextStyles.labelSmall,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
