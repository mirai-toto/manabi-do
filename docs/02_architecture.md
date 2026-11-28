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

`main.dart` → `ManabiDoApp`, which opens `OnboardingScreen` on first launch (and after a progress reset) and `ShellScreen` after that. No login.

---

## Navigation

`ShellScreen` holds the five tabs (Home, Characters, Vocabulary, Grammar, Settings) in an `IndexedStack`, each with its own nested `Navigator`. A bottom bar or a side rail switches them, depending on the width (`09_functional_features.md`).

Drill-down state (selected level, selected group) is lifted into Riverpod providers, so a tab re-tap or back can reset it step by step without `Navigator.pop` (`AGENTS.md`).

---

## Data Model

One SQLite file, `manabi_do_content.db`, holds both the content and the learner's progress. It is bundled as an asset and copied on first run to:

- **Linux debug**: the repo root (found via `.git`), so it is easy to inspect
- **Linux release**: `~/.local/share/<app>/` (XDG application support directory)
- **All other platforms**: `getApplicationDocumentsDirectory()`

Tables and columns: `lib/data/database/schema.drift`. When the bundled release changes, its content tables replace the old ones and `user_data_preservation.dart` carries progress across.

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
fails CI until the pinned release fits the schema (see Schema below).
`scripts/content/use_local_content.sh` puts manabi-content's working database in
instead, to see a content change in the app before it is released.

Kanji stroke-order SVGs (`kanjis.svg`) and grammar lessons (`grammar_lessons`, `grammar_exercises`) come the same way; they are authored in manabi-content.

---

## Schema

The schema has a single source of truth: **`manabi_do/lib/data/database/schema.drift`**.

Two very different consumers read that one file:

- **drift** generates the Dart table classes and row types from it
- **`pipeline/schema.py`** in [mirai-toto/manabi-content](https://github.com/mirai-toto/manabi-content) runs the same statements (from its copy, `schema/content.drift`) to build the shipped content DB

Keep it to plain `CREATE TABLE`. Only two drift-isms are tolerated, and both are translated for the Python side: a trailing `) AS RowName` naming the generated row class, and `DATETIME` / `BOOLEAN`, which drift stores as `INTEGER`.

The two consumers live in different repositories, and the dependency runs one way: this app pins a content release, so this app checks it. `test/content_asset_schema_test.dart` opens the pinned asset and a database drift builds from this file, and fails unless the schema number (asset, `content.lock` tag, `schemaVersion`), the tables and every column match. The content repo vendors a copy of this file and checks only itself against it; it never looks at this repo.

### Changing it

1. Edit `schema.drift`
2. Bump `schemaVersion` in `app_database.dart`
3. `dart run drift_dev schema dump lib/data/database/app_database.dart drift_schemas/`
4. `dart run drift_dev schema steps drift_schemas/ lib/data/database/schema_versions.dart`
5. Fill in the generated `fromNToN+1` case
6. Leave the branch unmerged. In manabi-content, with this branch checked out beside it, run `tools/take_schema.sh` (copies this file and the version, migrates its database), sync, merge there and tag `v<schema>.0`
7. Back here, pin that tag in `manabi_do/content.lock` (`scripts/content/fetch_content.sh --update-lock` after clearing `sha256`). `content_asset_schema_test.dart` now passes; merge

`drift_schemas/` holds the frozen snapshot per version and feeds step 4, so it stays under version control.

On a device, `stepByStep` migrates the existing database forward on open; the pinned release then replaces its content tables. The test above is what keeps the two from shipping out of step.

### Schema versus content

| change | mechanism |
|---|---|
| **schema** — a column, a table | a `stepByStep` case in `schema_versions.dart`. No asset rebuild. |
| **content** — new lessons, new sentences | cut a content release, repin `manabi_do/content.lock`. `user_data_preservation.dart` carries progress across the swap. |

Upgrades are generated rather than hand-written. Each step receives the schema **frozen at that version**, so editing `schema.drift` later cannot change what an old step means. That is what the previous `if (from < N)` chain could not do — it referenced current definitions, so old steps silently changed meaning and needed `try/catch` to survive.

The steps since v22, the baseline, are in `app_database.dart`.

---

## Grammar Lessons

The lesson and exercise format is written down in [manabi-content's `docs/03_grammar_lessons.md`](https://github.com/mirai-toto/manabi-content/blob/main/docs/03_grammar_lessons.md), beside the lesson files.

- `lib/data/grammar/grammar_models.dart` parses a lesson's `blocks_json` into `GrammarBlock`s and its exercises into `GrammarExercise`s. An unknown block type becomes `UnknownGrammarBlock` and renders nothing, so older app versions survive a new one; an unknown exercise type throws.
- `lib/presentation/widgets/grammar/grammar_block_renderer.dart` maps each block to its widget in `widgets/grammar/blocks/`, reusing the common widgets (`JapaneseText`, `CardContainer`, `SectionLabel`, `PillBadge`).

A new block type: add it to the spec, then a `GrammarBlock` subclass and its `fromJson` case, a widget in `widgets/grammar/blocks/`, and its case in the renderer. Ship that app release before a lesson uses the type.

---

## Design Reference

The design system is code: `lib/core/theme/` (tokens, dimensions, text styles), with one widgetbook use case per widget state in `lib/widgetbook/`. `scripts/design/build_design_reference.sh` turns them into a page with the colour tokens and their WCAG contrast grades, dimensions grouped by value (to flag collisions), usage counts (zero means dead) and a live preview of every widget, beside its class doc comment (`scripts/README.md`).

Adding a widget means adding a `@widgetbook.UseCase` in `lib/widgetbook/<area>_use_cases.dart` and running `dart run build_runner build`. What a widget is *for* is the doc comment on its class; there is no separate catalogue.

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

## Localization

Supported locales: `en`, `fr`, `de`. Locale is user-selectable in Settings and persisted via `SharedPreferences`.

ARB files under `lib/l10n/`. Code-generated accessors via `AppLocalizations`. Content translations (kanji meanings, vocabulary meanings, sentence translations) are stored in the database and looked up per locale at query time, with English as the fallback.
