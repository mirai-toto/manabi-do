# Manabi Do

<img src="manabi_do/assets/icons/app_icon.png" width="100px" alt="Manabi Do icon">

## Overview

Offline Japanese learning app: kana, kanji, vocabulary, and grammar, with spaced-repetition practice (FSRS).

### Features

- **Kana & kanji**: hiragana and katakana tables, N5–N1 kanji with readings, example words, stroke order, and audio
- **Vocabulary & grammar**: vocabulary in 5 frequency levels with example sentences, beginner and N5 grammar lessons
- **Interface**: English 🇬🇧 · French 🇫🇷 · German 🇩🇪
- **Fully offline**: no account, everything stays on the device ([privacy policy](https://mirai-toto.github.io/manabi-do/privacy/))

---

## Install

| Platform                                                                        | Link                                                                                         |
| ------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| <img src=".github/assets/android.svg" width="16" alt=""> Android                | [Google Play](https://play.google.com/store/apps/details?id=com.github.mirai_toto.manabi_do) |
| <img src=".github/assets/apple.svg" width="16" alt=""> iOS                      | _(coming soon: App Store)_                                                                   |
| <img src=".github/assets/linux.svg" width="16" alt=""> Linux                    | _(coming soon)_                                                                              |

---

## Development

### Git hooks

Run once after cloning to activate the local hooks (mirrors CI checks):

```bash
git config core.hooksPath .githooks
```

This enables:

- **pre-commit**: `flutter analyze` + `dart format` check
- **commit-msg**: conventional commit linting via `commitlint`

### Content

Kanji, vocabulary and grammar come as a prebuilt database from [manabi-content](https://github.com/mirai-toto/manabi-content). Download the version pinned in `manabi_do/content.lock` before building:

```bash
scripts/content/fetch_content.sh
```

### Design reference

Colour tokens, dimension and type scales, and every widget live: `bash scripts/design/build_design_reference.sh` (details in `scripts/README.md`).

### Linux

No local Flutter installation needed, everything runs inside Docker.

```bash
# Build and run
scripts/run/run-linux.sh
```

The `Dockerfile` and `docker-compose.yml` at the repo root define the build environment.

### Windows

Requires [Flutter SDK](https://docs.flutter.dev/get-started/install/windows) and Visual Studio 2022 with the C++ workload.

```powershell
cd manabi_do
flutter run -d windows
```

Release build:

```powershell
flutter build windows --release
```

Output: `build\windows\x64\runner\Release\manabi_do.exe`

---

## Credits

### Content

The kanji, vocabulary, sentences and grammar come from [manabi-content](https://github.com/mirai-toto/manabi-content). Its `ATTRIBUTION.md` credits every source and its licence.

### Algorithm

Spaced repetition uses the [FSRS algorithm](https://github.com/open-spaced-repetition/fsrs4anki) by Jarrett Ye, via the [`fsrs` Dart package](https://pub.dev/packages/fsrs).

---

## Support

Open an issue on [GitHub Issues](https://github.com/mirai-toto/manabi-do/issues) with as much detail as possible.
