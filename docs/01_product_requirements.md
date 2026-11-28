# Product Requirements — Manabi Do

## v1 Launch Checklist

Items are ordered by priority. All must ship before App Store / Play Store public release.

| # | Feature | Status |
|---|---------|--------|
| 1 | Grammar exercises (hand-authored alongside lesson JSON) | Not started |
| 2 | iOS / App Store build | Not started |
| 3 | SRS backup & restore via external drive (Google Drive primary) | Not started |
| 4 | German grammar translation | Done — `basics` and N5 shipped |

**Out of scope for v1:** Google/Apple sign-in with server-side sync (requires a backend — far future).

**Not urgent:** Tablet UI — visually intentional layouts on larger screens ([issue #42](https://github.com/mirai-toto/manabi-do/issues/42)).

---

## Target Platforms

Flutter — iOS, Android, macOS, Windows, Linux.
Full offline — no backend. All data and progress live on-device in SQLite.

v1 targets: Android (Play Store) and iOS (App Store). Desktop platforms are supported but not a v1 focus.

---

## Target Users

Learners with a basic Japanese foundation — they know all kana, some kanji, and have basic vocabulary. The app is not designed for absolute beginners.

---

## UX Flow

```
App launch → Home (ShellScreen)

ShellScreen tabs
  ├── Home       → domain cards + streak + SRS practice sessions
  ├── Characters → Kana tab / Kanji tab
  ├── Vocabulary → level selector → word list → word detail
  ├── Grammar    → chapter list → lesson list → lesson reader → exercises
  └── Settings   → theme, language, SRS settings
```

No landing screen, no login, no onboarding — the app opens directly on the Home tab.

---

## App Sections

### Home

Four domain cards: Kana, Kanji, Vocabulary, Grammar. Each card shows the total item count and the current SRS queue (due + new). Kana, Kanji, and Vocabulary cards have a practice button that launches an SRS session. A streak pill shows the number of consecutive review days.

Grammar is shown as a card that navigates to the Grammar tab. Grammar exercises are a v1 goal — there is no external exercise database, so exercises must be authored manually alongside lesson content.

### Characters

Two tabs: Kana and Kanji.

**Kana tab** — grid of hiragana and katakana grouped by row (gojuuon, dakuten). Tap a character to open a detail sheet with romaji, SRS level indicator, and a known/unknown toggle. Practice button opens an SRS flashcard session.

**Kanji tab** — list filterable by JLPT level (N5→N1). Shows each kanji with SRS level color. Tap → detail screen with:

- Animated stroke order (SVG from bundled assets)
- On/kun readings (locale-translated)
- Example vocabulary words with sentences
- TTS playback on example words
- Known/unknown toggle + SRS level indicator

### Vocabulary

Level selector (N5/N4/N3/N2/N1). Word list shows kanji form, kana reading, meaning, SRS level. Tap → detail with part of speech, related kanji link, example sentences with furigana, known/unknown toggle. Practice button opens an SRS flashcard session for that level.

### Grammar

Chapter list → lesson list → lesson reader (block-rendered content). Lessons are read from the bundled content database, built from `content/grammar/`. Grammar is always enabled; only `basics` and N5 have lessons so far.

---

## SRS System

Spaced repetition using the FSRS algorithm (`package:fsrs`). Applies to kana, kanji, and vocabulary.

Six SRS levels, each with a distinct color:

| Level      | Description                             |
| ---------- | --------------------------------------- |
| New        | Never seen                              |
| Learning   | In early learning phase                 |
| Apprentice | Short interval (< 7 days stability)     |
| Familiar   | Medium interval (7–21 days stability)   |
| Mastered   | Long interval (21–90 days stability)    |
| Expert     | Very long interval (90+ days stability) |

New cards per day are rate-limited. For kanji, new cards are introduced from the lowest JLPT level that still has unseen items (N5 → N4 → N3 → N2 → N1).

Progress also tracks a simple known/unknown toggle independently of SRS (stored in `progress_entries`).

---

## Data Backup & Restore

SRS progress must survive reinstalls and device changes. The approach is local backup/restore to an external drive — no server required:

- Export the SRS database to a file (e.g. Google Drive, local storage, or any other provider the OS exposes)
- Import from a previously exported file to restore progress

Google Drive is the primary target. A second provider may be added later.

Google/Apple sign-in with server-side sync is explicitly out of scope for v1 — it requires a backend and is a far-future feature.

---

## Streak

A streak counter shows the number of consecutive calendar days on which at least one SRS review was completed. Displayed as a pill on the Home screen.

---

## Exercise System

Exercises are attached to grammar lessons. The "basics" level is reference material and does not need exercises.

| Type              | Description                                                                                        | Priority |
| ----------------- | -------------------------------------------------------------------------------------------------- | -------- |
| Flashcard         | Grammar rule shown on front, user self-assesses recall                                             | Required |
| MCQ               | Japanese sentence shown, user picks the correct English meaning from N choices                     | Required |
| Sentence cloze    | Japanese sentence with grammar point blanked out, user picks the correct form from N choices       | Required |
| Sentence builder  | Scrambled sentence parts shown as tappable chips, user arranges them in the correct order          | Required |
| Error detection   | Two sentences shown (one correct, one with a grammar mistake), user picks the correct one          | Optional |

Drawing is kana/kanji-only and does not apply to grammar exercises.

Target: 10 exercises per lesson. This can be increased later if sessions feel too short.

The system is designed to be extensible — new types can be added without a full rewrite.

### Difficulty layers

Difficulty is controlled at two independent levels:

**1. Content difficulty — JLPT level (N5 → N1)**
Content (kanji, vocabulary, sentences) is tagged N5 (beginner) through N1 (advanced). Users browse and practice within a chosen level. In the home SRS session, new kanji cards are always introduced from the lowest level that still has unseen items, ensuring a natural progression.

**2. Exercise type difficulty — cognitive demand**
Within a session, exercise types vary in how much active recall they require:

| Exercise       | Demand      | Notes                                                       |
| -------------- | ----------- | ----------------------------------------------------------- |
| Flashcard      | Low         | Passive recognition; user self-assesses                     |
| MCQ            | Medium      | Must select correct answer from options                     |
| Sentence cloze | Medium–High | Contextual; requires understanding word usage in a sentence |
| Drawing        | High        | Active production; must reproduce correct stroke order      |

For kanji and vocabulary free-practice sessions, users can filter to a single exercise type (flashcard-only, MCQ-only) or use mixed mode. Home SRS sessions use a mixed mode weighted by what each item needs.

---

## Localization

UI language: English, French, German. Selectable in Settings.

Kanji meanings and vocabulary meanings are locale-translated via separate translation tables. Sentences have per-locale translations with English as fallback.

Progress and SRS state are locale-agnostic — they carry across language switches.

---

## Responsive Design

Mobile-first. Two layout breakpoints:

| Width   | Navigation                  |
| ------- | --------------------------- |
| < 600px | Bottom navigation bar       |
| ≥ 600px | Navigation rail (left side) |

The navigation rail and bottom bar are hidden during active practice sessions. Escape key navigates back on desktop/Linux.

Tablet support is not urgent. Today layouts adapt structurally at ≥600px (navigation rail, centred column up to 840px); layouts designed for larger screens are tracked in [issue #42](https://github.com/mirai-toto/manabi-do/issues/42).

---

## Design System

Material 3 (`useMaterial3: true`). Seed color: indigo (`#6B4EFF`). Light and dark theme, switchable in Settings. Default desktop window size: 390×844 (iPhone 14 portrait).
