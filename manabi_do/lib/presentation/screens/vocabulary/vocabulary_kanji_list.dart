import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/jlpt_level.dart';
import '../../../data/database/app_database.dart';
import '../../../l10n/l10n.dart';
import '../../providers/kanji_provider.dart';
import '../../providers/vocabulary_provider.dart';
import '../../widgets/widgets.dart';
import '../detail_navigation.dart';

/// The kanji a word is written with, including any outside the curriculum.
class VocabularyKanjiList extends ConsumerWidget {
  final int vocabularyId;
  final String word;
  const VocabularyKanjiList({
    super.key,
    required this.vocabularyId,
    required this.word,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<String> characters = kanjiCharactersIn(word);
    if (characters.isEmpty) return const SizedBox.shrink();
    final List<Kanji>? kanji = ref
        .watch(kanjiForVocabularyProvider(vocabularyId))
        .asData
        ?.value;
    if (kanji == null) return const SizedBox.shrink();
    return KanjiListSection(
      title: context.l10n.writtenWith,
      kanji: kanji,
      characters: characters,
    );
  }
}

/// A titled card of kanji rows. Only taught kanji open a detail screen.
class KanjiListSection extends StatelessWidget {
  final String title;
  final List<Kanji> kanji;
  final List<String>? characters;

  const KanjiListSection({
    super.key,
    required this.title,
    required this.kanji,
    this.characters,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, Kanji> byCharacter = {
      for (final Kanji entry in kanji) entry.character: entry,
    };
    final Iterable<String> shown = characters ?? byCharacter.keys;
    if (shown.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(title),
        const SizedBox(height: AppDimens.spaceSm),
        CardContainer(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.spaceMd,
            vertical: AppDimens.spaceXs,
          ),
          child: Column(
            children: [
              for (final (index, character) in shown.indexed) ...[
                if (index > 0)
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: context.tokens.outlineVariant,
                  ),
                if (byCharacter[character] case final Kanji entry)
                  _KanjiRow(kanji: entry)
                else
                  _UntaughtKanjiRow(character: character),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

const double _kanjiCellSize = 48;
const double _kanjiGlyphSize = 28;

class _UntaughtKanjiRow extends StatelessWidget {
  final String character;
  const _UntaughtKanjiRow({required this.character});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSm),
      child: Row(
        children: [
          CharacterCell(
            character: character,
            width: _kanjiCellSize,
            height: _kanjiCellSize,
            characterSize: _kanjiGlyphSize,
          ),
          const SizedBox(width: AppDimens.spaceMd),
          Expanded(
            child: Text(
              context.l10n.kanjiNotInCurriculum,
              style: AppTextStyles.bodySmall.copyWith(
                color: context.tokens.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KanjiRow extends ConsumerWidget {
  final Kanji kanji;
  const _KanjiRow({required this.kanji});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final (:meaning, :missingLanguage) = ref.watch(kanjiMeaningProvider(kanji));
    final color = levelColor(kanji.jlptLevel);
    final readings = [
      kanji.onReading,
      kanji.kunReading,
    ].where((r) => r.isNotEmpty).join(' / ');

    return Semantics(
      label: '${kanji.character}, $meaning',
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: () => openKanjiDetail(context, kanji.id),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSm),
          child: Row(
            children: [
              CharacterCell(
                character: kanji.character,
                accentColor: color,
                width: _kanjiCellSize,
                height: _kanjiCellSize,
                characterSize: _kanjiGlyphSize,
              ),
              const SizedBox(width: AppDimens.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TranslatedText(
                      meaning,
                      missingLanguage: missingLanguage,
                      style: AppTextStyles.body.copyWith(
                        color: t.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (readings.isNotEmpty)
                      Text(
                        readings,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: t.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimens.spaceSm),
              PillBadge(
                label: kanji.jlptLevel,
                color: color,
                background: color.withValues(alpha: 0.12),
                textStyle: AppTextStyles.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
