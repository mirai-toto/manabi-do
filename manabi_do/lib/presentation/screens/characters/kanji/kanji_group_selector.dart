import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/srs_cards_provider.dart';

import '../../../../core/srs/srs_level.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../data/database/app_database.dart';
import '../../../../core/theme/jlpt_level.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/level_label.dart';
import '../../../providers/kanji_provider.dart';
import '../../../widgets/widgets.dart';

/// Shows group cards for one kanji JLPT level with SRS progress. Navigates into
/// `KanjiGroupView` on tap; back button calls `onBack`.
class KanjiGroupSelector extends ConsumerWidget {
  final String level;
  final VoidCallback onBack;
  final VoidCallback onPractice;
  final void Function(int groupIndex) onSelectGroup;
  const KanjiGroupSelector({
    super.key,
    required this.level,
    required this.onBack,
    required this.onPractice,
    required this.onSelectGroup,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kanjiAsync = ref.watch(kanjiListProvider(level));
    final srsCards = ref.watch(srsCardsProvider('kanji')).asData?.value ?? {};
    final color = levelColor(level);

    final List<KanjiGroup> groups = kanjiAsync.asData?.value.groups ?? [];
    final int groupCount = groups.length;

    return ScrollFade(
      builder: (controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.only(bottom: AppDimens.spaceLg),
        children: [
          KanjiLevelHeader(
            level: level,
            label: levelLabel(level, context),
            color: color,
            onBack: onBack,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.spaceMd,
              vertical: AppDimens.spaceSm,
            ),
            child: PracticeButton(
              label: context.l10n.freePractice,
              color: color,
              onPressed: onPractice,
            ),
          ),
          if (kanjiAsync is AsyncLoading)
            const Center(child: AppSpinner.page())
          else
            Padding(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              child: Column(
                children: List.generate(groupCount, (i) {
                  // Groups have any size, so a group's place in the level is
                  // the count of kanji before it.
                  final int start = groups
                      .take(i)
                      .fold(0, (n, g) => n + g.kanji.length);
                  final List<Kanji> groupKanji = groups[i].kanji;
                  final int end = start + groupKanji.length;
                  final learnedCount = groupKanji
                      .where((k) => isSrsKnown(srsCards[k.id]))
                      .length;
                  final progress = groupKanji.isEmpty
                      ? 0.0
                      : learnedCount / groupKanji.length;

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: i < groupCount - 1 ? AppDimens.spaceSm : 0,
                    ),
                    child: StudyGroupCard(
                      title: context.l10n.groupN(groups[i].number),
                      rangeLabel:
                          '${start + 1}–$end · $learnedCount / ${groupKanji.length}',
                      progress: progress,
                      color: color,
                      onTap: () => onSelectGroup(i),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}
