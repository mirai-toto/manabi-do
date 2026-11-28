# Architecture — Manabi Do

## Tech Stack

| Component        | Choice                           | Reason                                                        |
| ---------------- | -------------------------------- | ------------------------------------------------------------- |
| Framework        | Flutter                          | One codebase, 5 platforms, smooth animations for stroke order |
| Language         | Dart                             | Bundled with Flutter                                          |
| Database         | SQLite via `drift`               | Offline first, typed queries, managed migrations              |
| State management | Riverpod                         | Modern Flutter standard                                       |
| SRS              | `package:fsrs`                   | FSRS algorithm for spaced repetition                          |
| UI               | Material 3                       | Adaptive navigation components, markdown support              |
| i18n             | `flutter_localizations` + `intl` | ARB-based, code-generated accessors                           |

---

## Application Architecture

Two layers: **Data** and **Presentation**. Inside Presentation, screens and providers sit on top of a thin **services** layer (`lib/presentation/services/`).

```
Presentation
  screens, widgets
      ↓
  providers (Riverpod)
      ↓
  services (queue and session building)
      ↓
AppDatabase (drift, all queries)
      ↓
SQLite (manabi_do_content.db)
```

Services hold the logic that is more than a query: which cards are due, which questions a session asks, how search ranks its matches. Providers call them, or call `AppDatabase` directly when a plain read is all they need.

| Service | What it does |
| --- | --- |
| `SrsQueueService` | Builds the due and new-card queues (see SRS Logic) |
| `ReviewQueueService` | Turns the daily queues into practice items |
| `KanjiSessionService`, `VocabularySessionService`, `GrammarSessionService`, `WritingSessionService` | Build the free-practice sessions for a level or group |
| `session_item_builders.dart` | One builder per exercise kind, shared by all of the above |
| `DashboardService` | The home screen's counters |
| `SearchService` | Ranked kanji and vocabulary search |
| `SrsService`, `GrammarProgressService` | Thin writers for SRS cards and grammar progress, so screens have one place to reset or unlock |
| `feedback_service.dart`, `support_service.dart` | Open the feedback email and the support page |

Pure rules that do not need the database (scheduling previews, queue budgets, reading parsers) live in `lib/core/`, so services and widgets can share them.

**Domain** (`lib/domain/`) holds the kana chart shapes (`KanaData`, `KanaRow`, `KanaEntry`) that the kana queries build. It has no runtime logic and no external dependencies.

---

## Entry Point

`main.dart` → `ManabiDoApp` → `ShellScreen`. No landing screen or login flow. The app opens directly on the Home tab.

---

## Navigation

`ShellScreen` manages five tabs via `IndexedStack`, each with its own nested `Navigator`:

1. Home
2. Characters
3. Vocabulary
4. Grammar
5. Settings

Navigation component:

- Mobile (< 600px): `AppNavBar` (bottom navigation bar)
- Wide (≥ 600px): `AppNavRail` (left navigation rail)

Both are hidden during active practice sessions. Hardware Escape key maps to back navigation on desktop/Linux.

Drill-down state (selected level, selected group) is lifted into Riverpod providers so tab re-taps and Escape can reset it without `Navigator.pop`.

---

## Data Model

A single SQLite file — `manabi_do_content.db` — is bundled as an asset and copied to a platform-specific directory on first run:

- **Linux debug** — repo root (located via `.git` detection), so the DB sits next to the source and is easy to inspect
- **Linux release** — `~/.local/share/<app>/` (XDG application support directory)
- **All other platforms** — `getApplicationDocumentsDirectory()`

If the bundled DB version marker changes, the existing DB is replaced and SRS progress is migrated across automatically.

`manabi_do_content.db` tables: `kanjis`, `kanji_translations`, `kanas`, `vocabulary_entries`, `vocabulary_senses`, `sense_labels`, `coverage_groups`, `sentences`, `sentence_translations`, `grammar_lessons`, `exercises`.

User progress tables (written at runtime): `progress_entries`, `srs_cards`.

See `docs/03_database.md` for full column-level schema.

---

## Content Pipeline

All app content is authored and compiled in a separate repository,
[mirai-toto/manabi-content](https://github.com/mirai-toto/manabi-content). This
app holds no Python and downloads no sources; it consumes a finished database:

```
mirai-toto/manabi-content              sources, pipeline, authored content
        ↓  git tag v<schema>.<revision>
manabi_do_content.db                   published as a release asset
        ↓  scripts/content/fetch_content.sh
manabi_do/assets/manabi_do_content.db  gitignored — fetched, never committed
```

`manabi_do/content.lock` pins the tag and its checksum; changing that file is the
whole upgrade. The schema number in the tag must equal `schemaVersion`, so a
schema change needs a matching release; `test/content_asset_schema_test.dart`
fails CI until the pinned release fits the schema (see `03_database.md`).
`scripts/content/use_local_content.sh` puts manabi-content's working database in
instead, to see a content change in the app before it is released.

---

## Design Reference

The design system is defined in code and inspected through two generated artefacts. Neither is committed: both are rebuilt on demand into `design-reference/` (gitignored).

```
lib/core/theme/*.dart          ← the design system itself
lib/widgetbook/*_use_cases.dart ← one use case per widget state
        ↓  scripts/design/build_design_reference.sh
design-reference/
  index.html    ← tokens, contrast, dimensions, type, and live widget previews
  widgetbook/   ← the widgetbook web build the previews embed
```

Run from the repo root. It builds, serves, and prints the URL:

```bash
bash scripts/design/build_design_reference.sh            # ~1 second
bash scripts/design/build_design_reference.sh --rebuild  # after changing a widget, ~90 seconds
bash scripts/design/build_design_reference.sh --help
```

The widgetbook bundle is the slow half and rarely changes, so it is only rebuilt on `--rebuild` or when missing; regenerating the page itself takes under a second. If `widgetbook.directories.g.dart` is newer than the staged bundle the script says so rather than showing you stale previews.

It has to go over HTTP. Opened from disk, `file://` renders each preview iframe as a directory listing rather than serving the folder's `index.html`, and Flutter will not boot from `file://` regardless.

The release bundle is ~90 MB on disk: 22 MB of content DB that the widgetbook never queries, 20 MB of bundled fonts, and 37 MB of CanvasKit variants of which a browser fetches exactly one. Transfer size per visitor is closer to 15 MB. If that ever matters for a deploy, the content DB is the obvious thing to drop first.

**`scripts/design/gen_design_reference.dart`** parses `app_tokens.dart`, `app_dimens.dart`, `app_text_styles.dart`, `jlpt_level.dart`, `srs_level.dart` and `widgetbook.directories.g.dart`, so the page cannot drift from the code. It fails loudly rather than emitting an empty page. Beyond listing the tokens it computes three things the source does not state:

- **Contrast ratios** for every foreground/background pair the app actually uses, graded against WCAG AA, in both themes.
- **Dimensions grouped by value**, so two names holding the same number are flagged as a likely collision.
- **Usage counts** for every colour, dimension and text style, cross-referenced against `lib/`. Zero means dead.

Widget previews are `<iframe>`s into the widgetbook in preview mode (`widgetbook/#/?path=<folder>/<component>/<use-case>&preview`), so a tile shows the real widget rather than a copy of it. They boot lazily on scroll because each one starts a Flutter engine.

If you only want to browse widgets interactively, skip the reference and run the widgetbook directly:

```bash
flutter run -t lib/widgetbook.dart
```

Adding a widget means adding a `@widgetbook.UseCase` in `lib/widgetbook/<area>_use_cases.dart` and re-running `dart run build_runner build` to regenerate `widgetbook.directories.g.dart`.

What a widget is *for* is the doc comment on its class. The reference reads those and prints them beside the live preview, and reports any previewed widget that has none — so the description lives next to the code and cannot drift from it. There is no separate catalogue.

---

## SRS Logic

`SrsQueueService` builds the review queues, returning `List<(T, Card?)>` pairs. It reads rows through `AppDatabase` and applies the policy from `core/srs/srs_queue.dart`:

- `allDueKana` — due hiragana + katakana with a shared new-card budget
- `allDueKanji` — due kanji from all levels; new cards from the lowest JLPT level with unseen items
- `allDueVocabulary` / `vocabulary(level)` — due vocabulary globally or per level
- `kana(type)` / `kanji(level)` — per-type sessions for the Characters tab

New card rate is enforced by `countSeenToday(itemType)` — cards whose `first_seen_at` falls on the current calendar day count against the daily limit. `remainingNewCards` and `newCardsFromEasiestLevel` are pure functions in `core/srs/srs_queue.dart`, shared with the home screen's new-card counters so the two cannot disagree.

`DashboardService` drives the home screen's counters off the same rules, with the arithmetic in `core/srs/dashboard_stats.dart`:

- due counts read a projection of `(item_type, due)` rather than parsing card JSON
- progress counts parse the cards, because "known" is a stability threshold (`isSrsKnown`)
- new-card counts ask for totals only once today's budget is known to have something left

Streak and the week strip both come from `watchReviewDates()` — `srs_cards.card_json` → `lastReview`, grouped to local calendar days. The streak is the run of consecutive days ending today.

---

## Practice Sessions

A session service turns a queue of `(item, Card?)` pairs into `PracticeItem`s. Each one carries the SRS identity, a `PracticeSummary` for the review screen, and a `PracticeQuestion` — a sealed type in `presentation/models/practice_question.dart` describing what to ask:

| Question | Body |
| --- | --- |
| `FlashcardQuestion` | `PracticeFlashcardBody` |
| `McqQuestion` | `PracticeMcqBody` |
| `DrawingQuestion` | `KanjiDrawingBody` |
| `SentenceClozeQuestion` | `SentenceClozeBody` |
| `GrammarClozeQuestion` / `GrammarBuilderQuestion` / `GrammarErrorQuestion` | the matching grammar body |

`PracticeQuestionBody` is the only place that maps one to the other. It also resolves the three things a question deliberately leaves out, because they are not the service's to decide:

- **colour** — from `level`, or the session's own colour when the question has no level of its own (grammar)
- **wording** — `L10nText` callbacks resolved against the active translations at build time, so a locale change is picked up without rebuilding the queue
- **detail navigation** — `kanjiDetailId` becomes a route push

Anything that changes while a card is on screen — position in the queue, the answer callback, the settings — is passed at build time rather than captured when the queue was built. That is what lets the in-session settings sheet affect the card already showing.

---

## Kanji SVG Assets

Stroke order SVGs are stored in the `kanjis.svg` column of `manabi_do_content.db`. They are loaded at runtime by `KanjiStrokesProvider` via a DB query and rendered as animated paths. The source SVG files live in the content repo under `content/characters/kanji_svg/` and are embedded into the DB there.

---

## Grammar Content

Grammar lessons are authored as JSON files in the content repo under `content/grammar/`, using a recursive chapter/lesson structure. Its pipeline walks the tree and writes every lesson into the `grammar_lessons` table, so authoring a lesson happens there, not here. The block format is defined in `docs/04_grammar_lesson_widgets.md`.

---

## Localization

Supported locales: `en`, `fr`, `de`. Locale is user-selectable in Settings and persisted via `SharedPreferences`.

ARB files under `lib/l10n/`. Code-generated accessors via `AppLocalizations`. Content translations (kanji meanings, vocabulary meanings, sentence translations) are stored in the database and looked up per locale at query time, with English as the fallback.

---

## External Data Sources

See `docs/03_database.md` for data sources, coverage, and known gaps.
