// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Manabi Do';

  @override
  String get tagline => 'Learn Japanese · offline, at your pace';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get signInWithApple => 'Sign in with Apple';

  @override
  String get continueAsGuest => 'Continue as guest →';

  @override
  String get or => 'or';

  @override
  String get sectionGrammar => 'Grammar';

  @override
  String get sectionCharacters => 'Characters';

  @override
  String get sectionVocabulary => 'Vocabulary';

  @override
  String get tabHiragana => 'Hiragana';

  @override
  String get tabKatakana => 'Katakana';

  @override
  String get tabKanji => 'Kanji';

  @override
  String get kana => 'Kana';

  @override
  String get skipKana => 'Skip (exclude from practice)';

  @override
  String get skippedKana => 'Skipped';

  @override
  String get statusNotStarted => 'Not started';

  @override
  String get chapterLocked => 'Chapter locked';

  @override
  String get chapterLockedBody =>
      'Complete the previous chapter to unlock this one, or continue anyway.';

  @override
  String get groupLocked => 'Group locked';

  @override
  String get groupLockedBody =>
      'Complete the previous group to unlock this one, or continue anyway.';

  @override
  String get lessonLocked => 'Lesson locked';

  @override
  String get lessonLockedBody =>
      'Complete the previous lesson to unlock this one, or continue anyway.';

  @override
  String get chapterUnlockAnyway => 'Unlock anyway';

  @override
  String get exampleWords => 'Example Words';

  @override
  String get readings => 'Readings';

  @override
  String difficultyLevel(int level) {
    return 'Difficulty $level';
  }

  @override
  String chapterN(String number) {
    return 'Chapter $number';
  }

  @override
  String nLessons(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lessons',
      one: '1 lesson',
    );
    return '$_temp0';
  }

  @override
  String lessonsProgress(int done, int total) {
    return '$done / $total lessons';
  }

  @override
  String get multipleChoice => 'Multiple Choice';

  @override
  String get sentenceFillIn => 'Sentence';

  @override
  String get sentenceFillInPrompt => 'Fill in the blank';

  @override
  String get practice => 'Practice →';

  @override
  String get sessionComplete => 'Session complete!';

  @override
  String get retry => 'Retry';

  @override
  String get nextLesson => 'Next lesson →';

  @override
  String get lessonStart => 'Start';

  @override
  String get lessonStateStarted => 'Started';

  @override
  String get lessonStateKnown => 'Known';

  @override
  String get lessonStateUnknown => 'Unknown';

  @override
  String get lessonStateLocked => 'Locked';

  @override
  String get markLessonAsCompleted => 'Mark as completed';

  @override
  String get lessonMarkedCompleted => 'Completed';

  @override
  String get dailyTraining => 'Daily Training';

  @override
  String get writingPractice => 'Writing Practice';

  @override
  String get next => 'Next →';

  @override
  String get correct => 'Correct';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get missed => 'Missed';

  @override
  String get timeSpent => 'Time spent';

  @override
  String get flashcardDefaultPrompt => 'What does this mean?';

  @override
  String get flashcardJapaneseQuestion => 'How do you say this in Japanese?';

  @override
  String get tapToReveal => 'Tap to reveal';

  @override
  String get tapToHide => 'Tap to hide';

  @override
  String get flashcardNotYet => '✗  Not yet';

  @override
  String get flashcardGotIt => '✓  Got it';

  @override
  String get navSettings => 'Settings';

  @override
  String get navHome => 'Home';

  @override
  String get navVocabulary => 'Vocab';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get greetingSubtitle => 'Let\'s study some Japanese';

  @override
  String get streakLabel => 'day streak';

  @override
  String get streakSubtitle => 'Keep it up!';

  @override
  String get todaysSession => 'Today\'s session';

  @override
  String reviewsDueUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'reviews due',
      one: 'review due',
    );
    return '$_temp0';
  }

  @override
  String get startReviews => 'Start reviews';

  @override
  String get yourDecks => 'Your decks';

  @override
  String get keepLearning => 'Keep learning';

  @override
  String get thisWeek => 'This week';

  @override
  String nNewToday(int count) {
    return '$count new today';
  }

  @override
  String nDue(int count) {
    return '$count due';
  }

  @override
  String reviewNDue(int count) {
    return 'Review $count due';
  }

  @override
  String lessonOfTotal(int index, int total) {
    return 'Lesson $index of $total';
  }

  @override
  String get strokeOrderPlaceholder => '▶ Stroke order animation';

  @override
  String get strokeOrder => 'Stroke Order';

  @override
  String get selectLevel => 'Select a Level';

  @override
  String get onyomi => 'onyomi';

  @override
  String get kunyomi => 'kunyomi';

  @override
  String get noExampleWordsFound => 'No example words found';

  @override
  String get posNoun => 'Noun';

  @override
  String get posVerb => 'Verb';

  @override
  String get posAdverb => 'Adverb';

  @override
  String get posNaAdjective => 'Na-adjective';

  @override
  String get posIAdjective => 'I-adjective';

  @override
  String get posNoAdjective => 'No-adjective';

  @override
  String get posExpression => 'Expression';

  @override
  String get posConjunction => 'Conjunction';

  @override
  String get posInterjection => 'Interjection';

  @override
  String get posPronoun => 'Pronoun';

  @override
  String get posNumeral => 'Numeral';

  @override
  String get posPrefix => 'Prefix';

  @override
  String get posSuffix => 'Suffix';

  @override
  String get posParticle => 'Particle';

  @override
  String get posCounter => 'Counter';

  @override
  String get posAuxiliaryVerb => 'Aux. verb';

  @override
  String get posAuxiliary => 'Auxiliary';

  @override
  String get posCopula => 'Copula';

  @override
  String get posAuxiliaryAdjective => 'Aux. adjective';

  @override
  String get posPreNounAdj => 'Pre-noun adj.';

  @override
  String get posAdjIxClass => 'Adj. (ii/yoi)';

  @override
  String get posPrenominalAdj => 'Prenominal adj.';

  @override
  String get posNounSuffix => 'Noun suffix';

  @override
  String get posNounPrefix => 'Noun prefix';

  @override
  String get posSuruSpecial => 'Suru verb (special)';

  @override
  String get posSuruIrregular => 'Suru verb (irreg.)';

  @override
  String get levelN5 => 'Beginner';

  @override
  String get levelN4 => 'Elementary';

  @override
  String get levelN3 => 'Intermediate';

  @override
  String get levelN2 => 'Upper-Intermediate';

  @override
  String get levelN1 => 'Advanced';

  @override
  String get vocabularyLevel1 => 'Most common';

  @override
  String get vocabularyLevel2 => 'Very common';

  @override
  String get vocabularyLevel3 => 'Common';

  @override
  String get vocabularyLevel4 => 'Uncommon';

  @override
  String get vocabularyLevel5 => 'Rare';

  @override
  String get meaning => 'Meaning';

  @override
  String nMeanings(int count) {
    return '$count meanings';
  }

  @override
  String showNMoreMeanings(int count) {
    return 'Show $count more';
  }

  @override
  String get exampleSentences => 'In a sentence';

  @override
  String translationFallbackNotice(String language) {
    return 'No $language translation for this yet, so the English is shown.';
  }

  @override
  String get meaningsInEnglish => 'In English';

  @override
  String translationCoarseNotice(String language) {
    return '$language has one entry for this word, so the English senses are shown too.';
  }

  @override
  String get writtenWith => 'Written with';

  @override
  String get youCanRead => 'You can read';

  @override
  String get ofWrittenJapanese => 'of everything written in Japanese';

  @override
  String coverageAtLeast(int percent) {
    return 'at least $percent%';
  }

  @override
  String get finishThisLevel => 'Finish this level';

  @override
  String levelReaches(int count) {
    return 'readable, from $count words';
  }

  @override
  String get vocabularyLevels => 'Levels';

  @override
  String charactersSubtitle(int total) {
    return 'Kana · Kanji N5–N1 · $total kana';
  }

  @override
  String get charactersSubtitleShort => 'Kana · Kanji N5–N1';

  @override
  String nKanji(int count) {
    return '$count kanji';
  }

  @override
  String get kanaRowVowels => 'Vowels';

  @override
  String get settingsResetProgress => 'Reset all progress';

  @override
  String get resetProgressTitle => 'Reset all progress?';

  @override
  String get resetProgressBody =>
      'All SRS cards will be permanently deleted, and the app will start again from the welcome screens.';

  @override
  String get resetKanaTitle => 'Reset this kana?';

  @override
  String get resetKanjiTitle => 'Reset this kanji?';

  @override
  String get resetKanaBody =>
      'SRS data for this character will be permanently deleted.';

  @override
  String get resetCharacterProgress => 'Reset this character\'s progress';

  @override
  String get resetConfirm => 'Reset';

  @override
  String get cancel => 'Cancel';

  @override
  String get settingsPractice => 'Practice';

  @override
  String get settingsExercises => 'Exercises';

  @override
  String get settingsStudyScopeNote => 'Applies to every graded session.';

  @override
  String get settingsHomeScreen => 'Home screen';

  @override
  String get settingsHomeScreenHint =>
      'Turn a section off to hide it from Home and stop its daily reviews.';

  @override
  String get settingsApp => 'App';

  @override
  String get settingsHomeAll => 'All sections';

  @override
  String get settingsHomeNone => 'None';

  @override
  String get settingsPracticeNewCharacters => 'New characters per day';

  @override
  String get settingsPracticeNewVocabulary => 'New vocabulary per day';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsSendFeedback => 'Send feedback';

  @override
  String get feedbackEmailSubject => 'Manabi Do feedback';

  @override
  String get feedbackEmailBodyHint =>
      'What works, what doesn\'t, and what\'s missing.';

  @override
  String feedbackNoMailApp(String email) {
    return 'No email app found. Address: $email';
  }

  @override
  String get feedbackAddressCopied => 'Address copied';

  @override
  String get settingsSupportDeveloper => 'Support development';

  @override
  String supportNoBrowser(String url) {
    return 'Couldn\'t open the link. $url';
  }

  @override
  String get supportLinkCopied => 'Link copied';

  @override
  String get aboutTitle => 'About';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDataSources => 'Data sources';

  @override
  String get aboutDataSourcesIntro =>
      'The app\'s words, kanji, sentences and frequency data all come from outside sources. Each one is named here with the licence it asks for.';

  @override
  String get aboutEdrdgNotice =>
      'This app uses JMdict and KANJIDIC2, published by the Electronic Dictionary Research and Development Group (EDRDG) under a Creative Commons Attribution-ShareAlike 4.0 International licence.';

  @override
  String get aboutEdrdgLink => 'edrdg.org';

  @override
  String get aboutKanjiVgNotice =>
      'Kanji stroke order diagrams use KanjiVG by Ulrich Apel, licensed under Creative Commons Attribution-ShareAlike 3.0 Unported.';

  @override
  String get aboutKanjiVgLink => 'kanjivg.tagaini.net';

  @override
  String get aboutTatoebaNotice =>
      'Example sentences are sourced from Tatoeba (tatoeba.org), a community-built multilingual corpus, licensed under Creative Commons Attribution 2.0.';

  @override
  String get aboutTatoebaLink => 'tatoeba.org';

  @override
  String get aboutWallerNotice =>
      'Kanji difficulty levels come from davidluzgouveia/kanji-data, built on the JLPT vocabulary and kanji lists compiled by Jonathan Waller, licensed under Creative Commons Attribution. His vocabulary lists also set the word levels in versions before 24.';

  @override
  String get aboutWallerLink => 'tanos.co.uk';

  @override
  String get aboutJanomeNotice =>
      'Example sentences are chosen with Janome, a Japanese morphological analyser, licensed under the Apache License 2.0. It decides which words a sentence really contains.';

  @override
  String get aboutJanomeLink => 'mocobeta.github.io/janome';

  @override
  String get aboutBccwjNotice =>
      'Word difficulty, the vocabulary levels and the share of written Japanese each study group covers are all calculated from word frequency in the Balanced Corpus of Contemporary Written Japanese, published by the National Institute for Japanese Language and Linguistics (NINJAL).';

  @override
  String get aboutBccwjLink => 'clrd.ninjal.ac.jp';

  @override
  String get aboutOpenSourceLicenses => 'Open source licenses';

  @override
  String get practiceSessionDone => 'Session complete';

  @override
  String practiceReviewed(int count) {
    return '$count reviewed';
  }

  @override
  String practiceGotIt(int count) {
    return '$count got it';
  }

  @override
  String practiceNotYet(int count) {
    return '$count not yet';
  }

  @override
  String get practiceEmpty => 'Nothing to review · come back tomorrow!';

  @override
  String get practiceDone => 'Done';

  @override
  String get quitPracticeTitle => 'Leave session?';

  @override
  String get quitPracticeBody => 'Your remaining items won\'t be reviewed.';

  @override
  String get quit => 'Leave';

  @override
  String get drawingPractice => 'Practice Drawing';

  @override
  String get selfAssessQuestion => 'Did you get it right?';

  @override
  String get ratingAgain => 'Again';

  @override
  String get ratingHard => 'Hard';

  @override
  String get ratingGood => 'Good';

  @override
  String get ratingEasy => 'Easy';

  @override
  String get drawingReference => 'Reference';

  @override
  String get drawingYourAnswer => 'Your answer';

  @override
  String get drawingCheck => 'Check';

  @override
  String get drawingUndo => 'Undo';

  @override
  String get drawingClear => 'Clear';

  @override
  String get drawingHint => 'Hint';

  @override
  String drawingStrokeCount(int count) {
    return '$count strokes';
  }

  @override
  String drawingMistakeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mistakes',
      one: '1 mistake',
      zero: 'Perfect!',
    );
    return '$_temp0';
  }

  @override
  String get mcqSelectKanaReading => 'What is the reading of this kana?';

  @override
  String get mcqSelectMeaning => 'What does this kanji mean?';

  @override
  String get mcqSelectWordMeaning => 'What does this word mean?';

  @override
  String mcqSelectKanji(String meaning) {
    return 'Select the kanji for: \"$meaning\"';
  }

  @override
  String get srsStateNew => 'New';

  @override
  String get srsStateLearning => 'Learning';

  @override
  String get srsStateApprentice => 'Apprentice';

  @override
  String get srsStateFamiliar => 'Familiar';

  @override
  String get srsStateMastered => 'Mastered';

  @override
  String get srsStateExpert => 'Expert';

  @override
  String get srsDueToday => 'Due today';

  @override
  String srsDueIn(int days) {
    return 'Due in ${days}d';
  }

  @override
  String get openWord => 'Open';

  @override
  String nWords(int count) {
    return '$count words';
  }

  @override
  String vocabularySubtitle(int total) {
    return '$total words to discover';
  }

  @override
  String get vocabularySubtitleShort => 'Words to discover';

  @override
  String nNew(int count) {
    return '$count new';
  }

  @override
  String get reviewsDueSubtitle => 'Tap to start your session';

  @override
  String get reviewNow => 'Review now';

  @override
  String get studyNow => 'Study now';

  @override
  String get reviewAndStudy => 'Review & study';

  @override
  String get viewDetail => 'View detail';

  @override
  String get sessionReview => 'Session review';

  @override
  String get reviewClozePrompt => 'Choose the word that fits the sentence';

  @override
  String get sessionReviewEmpty => 'You haven\'t answered anything yet.';

  @override
  String sessionReviewCount(int answered, int total) {
    return '$answered of $total';
  }

  @override
  String get sessionReviewYourAnswer => 'Your answer';

  @override
  String get sessionReviewCorrectAnswer => 'Correct answer';

  @override
  String get sessionReviewChangeGrade => 'Change the grade';

  @override
  String sessionReviewShowAll(int count) {
    return 'Show all $count meanings';
  }

  @override
  String get sessionReviewShowLess => 'Show less';

  @override
  String get ratingIncorrect => 'Incorrect';

  @override
  String get ratingCorrect => 'Correct';

  @override
  String get reviewKindKanjiWriting => 'Kanji · writing';

  @override
  String get reviewKindVocabularySentence => 'Vocabulary · sentence';

  @override
  String reviewDrawPrompt(String meaning) {
    return 'Draw the kanji for: $meaning';
  }

  @override
  String get allCaughtUp => 'All caught up!';

  @override
  String get allCaughtUpSubtitle => 'Come back later for more reviews';

  @override
  String get grammarChapters => 'Themes';

  @override
  String get japaneseBasics => 'Japanese Basics';

  @override
  String get japaneseBasicsSubtitle => 'Language fundamentals';

  @override
  String get grammarSubtitle => 'Basics & JLPT N5–N1';

  @override
  String get searchKanji => 'Search kanji';

  @override
  String get searchKanjiHint => 'Kanji, reading, or meaning…';

  @override
  String get searchKanjiPrompt => 'Search by kanji, reading, or meaning';

  @override
  String get searchVocabulary => 'Search vocabulary';

  @override
  String get searchVocabularyHint => 'Word, reading, or meaning…';

  @override
  String get noResults => 'No results';

  @override
  String groupN(int n) {
    return 'Group $n';
  }

  @override
  String get practiceSettingsTitle => 'Practice settings';

  @override
  String get practiceSettingsRecognition => 'Recognition';

  @override
  String get recognitionStrict => 'Strict';

  @override
  String get recognitionNormal => 'Normal';

  @override
  String get recognitionLenient => 'Lenient';

  @override
  String get practiceSettingsSessionLength => 'Free practice length';

  @override
  String get practiceSettingsMcqChoices => 'Options per question';

  @override
  String get sessionLengthHint => 'Takes effect next session';

  @override
  String get practiceSettingsHint => 'Hint';

  @override
  String get hintMeaning => 'Meaning';

  @override
  String get hintReadings => 'Readings';

  @override
  String get hintBoth => 'Both';

  @override
  String get ghostKanjiLabel => 'Ghost kanji';

  @override
  String get ghostKanjiSubtitle => 'Show kanji outline while drawing';

  @override
  String get snapToReferenceLabel => 'Snap to reference';

  @override
  String get snapToReferenceSubtitle =>
      'Replace correct strokes with clean reference';

  @override
  String get showStrokeCountLabel => 'Show stroke count';

  @override
  String get showStrokeCountSubtitle => 'Display number of strokes as a hint';

  @override
  String get autoAdvanceLabel => 'Auto-advance';

  @override
  String get autoAdvanceSubtitle =>
      'Move on automatically, scoring each answer for you';

  @override
  String get hintUsedFeedback => 'Hint used · marked as missed';

  @override
  String get flashcardPractice => 'Flashcard';

  @override
  String get mcqPractice => 'Multiple Choice';

  @override
  String get freePractice => 'Free Practice';

  @override
  String get sentencePractice => 'Sentences';

  @override
  String get sentenceSettingsLabel => 'Sentence exercise';

  @override
  String get showMcqFuriganaLabel => 'Furigana in prompt';

  @override
  String get showMcqFuriganaSubtitle =>
      'Show reading above kanji in the Japanese word';

  @override
  String get showSentenceFuriganaLabel => 'Furigana in question';

  @override
  String get showSentenceFuriganaSubtitle =>
      'Show reading above kanji in the sentence';

  @override
  String get showChoiceFuriganaLabel => 'Furigana in choices';

  @override
  String get showChoiceFuriganaSubtitle =>
      'Show reading above kanji in answer options';

  @override
  String get translationModeLabel => 'Translation';

  @override
  String get translationModeAlways => 'Always';

  @override
  String get translationModeOnDemand => 'Button';

  @override
  String get translationModeNever => 'Never';

  @override
  String get nativeTranslationOnlyLabel => 'My language only';

  @override
  String get nativeTranslationOnlySubtitle =>
      'Skip sentences with no translation in your language';

  @override
  String get japanese => 'Japanese';

  @override
  String get copyJapanese => 'Copy Japanese';

  @override
  String get copyTranslation => 'Copy translation';

  @override
  String get copiedToClipboard => 'Copied';

  @override
  String get kanjiInSentence => 'Kanji in this sentence';

  @override
  String get wordsInSentence => 'Words in this sentence';

  @override
  String writtenAs(String form) {
    return 'as $form';
  }

  @override
  String get viewSentence => 'View sentence';

  @override
  String get copy => 'Copy';

  @override
  String get hide => 'Hide';

  @override
  String get grammarPractice => 'Practice';

  @override
  String get grammarMcqPrompt => 'What does this sentence mean?';

  @override
  String get grammarBuilderPrompt => 'Arrange the sentence';

  @override
  String get grammarErrorDetectionPrompt => 'Which sentence is correct?';

  @override
  String get example => 'Example';

  @override
  String get showExampleLabel => 'Show example';

  @override
  String get showExampleSubtitle =>
      'Display an example sentence on vocabulary and grammar flashcards';

  @override
  String get speakPronunciation => 'Play pronunciation';

  @override
  String get settingsDetailedGrading => 'Detailed grading';

  @override
  String get settingsDetailedGradingSubtitle =>
      'Grade with Again / Hard / Good / Easy instead of just Not yet / Got it';

  @override
  String get replayStrokeOrder => 'Replay stroke order';

  @override
  String increaseSetting(String label) {
    return 'Increase $label';
  }

  @override
  String decreaseSetting(String label) {
    return 'Decrease $label';
  }

  @override
  String get deckCaughtUp => 'Caught up';

  @override
  String get deckNotStarted => 'Start';

  @override
  String get deckContinue => 'Continue';

  @override
  String get onboardingWelcome => 'Welcome';

  @override
  String get onboardingLanguageBody =>
      'Pick the language you want meanings and lessons in. You can change it later in Settings.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingHookTitle => '750 words is half of it';

  @override
  String get onboardingHookBody =>
      'Words are taught in the order people actually write them, measured against 18 million words of Japanese. The first level alone covers half of everything written.';

  @override
  String onboardingLevelWords(int level, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Level $level · $countString words';
  }

  @override
  String get onboardingStudyTitle => 'What do you want to learn?';

  @override
  String get onboardingStudyBody =>
      'Turn on what you want on your home screen. Nothing is locked — you can add the rest whenever.';

  @override
  String get onboardingPaceTitle => 'How much a day?';

  @override
  String get onboardingPaceBody =>
      'New items per day. Reviews come on top, and they settle once you have a few days behind you.';

  @override
  String onboardingPaceEstimate(int minutes) {
    return 'About $minutes minutes a day';
  }

  @override
  String get onboardingStart => 'Start learning';

  @override
  String get onboardingSkip => 'Set it up later';

  @override
  String get onboardingPickOne => 'Choose at least one to carry on.';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String intervalMinutes(int n) {
    return '${n}m';
  }

  @override
  String intervalHours(int n) {
    return '${n}h';
  }

  @override
  String intervalDays(int n) {
    return '${n}d';
  }

  @override
  String intervalMonths(int n) {
    return '${n}mo';
  }

  @override
  String get loadError => 'Couldn\'t load this. Try again later.';

  @override
  String widgetNextReview(String time) {
    return 'Next at $time';
  }

  @override
  String get widgetKanjiOfTheDay => 'Kanji of the day';

  @override
  String get widgetResume => 'Resume';

  @override
  String get widgetAllLessonsRead => 'Every lesson read';

  @override
  String get widgetActivityRange => 'Last 20 weeks';

  @override
  String get widgetLess => 'Less';

  @override
  String get widgetMore => 'More';

  @override
  String get reminderChannelName => 'Study reminders';

  @override
  String get reminderChannelDescription =>
      'A daily nudge when reviews are waiting';

  @override
  String reminderDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews due',
      one: '$count review due',
    );
    return '$_temp0';
  }

  @override
  String get reminderDueBody => 'A few minutes now keeps them fresh';

  @override
  String reminderStreakBody(int days) {
    return 'Keep your $days-day streak going';
  }

  @override
  String reminderStreakTitle(int days) {
    return 'Keep your $days-day streak';
  }

  @override
  String get reminderStreakOnlyBody => 'One short session today keeps it going';

  @override
  String get settingsReminders => 'Reminders';

  @override
  String get settingsDailyReminder => 'Daily reminder';

  @override
  String get settingsReminderTime => 'Time';

  @override
  String get settingsRemindersNote =>
      'Sent only when reviews are due or your streak is at risk.';

  @override
  String get remindersBlocked => 'Notifications are turned off for Manabi Do.';

  @override
  String get remindersOpenSystemSettings => 'Open settings';

  @override
  String get onboardingRemindersTitle => 'A daily reminder?';

  @override
  String get onboardingRemindersBody =>
      'One notification a day, only when reviews are waiting or your streak is at risk. You can change it in Settings at any time.';

  @override
  String get onboardingRemindMe => 'Remind me';

  @override
  String get onboardingNotNow => 'Not now';

  @override
  String onboardingReminderAt(String time) {
    return 'Every day at $time';
  }

  @override
  String get settingsColourTheme => 'Colour theme';

  @override
  String get summarySessionComplete => 'Session complete';

  @override
  String get summaryPracticeComplete => 'Practice complete';

  @override
  String summaryReviewedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards reviewed',
      one: '1 card reviewed',
    );
    return '$_temp0';
  }

  @override
  String get summaryAllDoneTitle => 'Today\'s reviews are done';

  @override
  String summaryPracticeTitle(int got, int total) {
    return '$got of $total right';
  }

  @override
  String summaryMetaMixed(String time, int remembered, int again) {
    return '$time · $remembered remembered, $again to look at again';
  }

  @override
  String summaryMetaPerfect(String time) {
    return '$time · every one remembered';
  }

  @override
  String get practiceModeTitle => 'Practice mode: not recorded';

  @override
  String get practiceModeBody =>
      'Train as much as you like. Your review schedule only moves with today\'s reviews on Home.';

  @override
  String get practiceModeGoToReviews => 'Go to today\'s reviews';

  @override
  String get summaryFreePracticeNote =>
      'Free practice. Nothing here changes your review schedule.';

  @override
  String summaryStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days-day streak',
      one: '1-day streak',
    );
    return '$_temp0';
  }

  @override
  String summaryStreakToday(int days) {
    return 'Today counts. Come back tomorrow to make it $days.';
  }

  @override
  String get summaryHowItWent => 'How it went';

  @override
  String get summaryLookAgain => 'Look again';

  @override
  String summaryAllAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count answers',
      one: 'See the answer',
    );
    return '$_temp0';
  }

  @override
  String get summaryYouChose => 'You chose';

  @override
  String get summaryHardNote => 'Right, but it took a moment';

  @override
  String get summaryComingBack => 'Coming back';

  @override
  String get summaryLaterToday => 'later today';

  @override
  String get summaryTomorrow => 'tomorrow';

  @override
  String get summaryLater => 'later';

  @override
  String summaryNextAt(String time) {
    return 'next at $time';
  }

  @override
  String summaryNextTomorrow(String time) {
    return 'next tomorrow at $time';
  }

  @override
  String summaryNextOn(String time) {
    return 'next on $time';
  }

  @override
  String summaryStillDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews are still due today',
      one: '1 review is still due today',
    );
    return '$_temp0';
  }

  @override
  String get summaryContinue => 'Continue reviews';

  @override
  String summaryPracticeMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Practice the $count again',
      one: 'Practice it again',
    );
    return '$_temp0';
  }

  @override
  String summaryPracticeAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count again',
      one: 'Practice it again',
    );
    return '$_temp0';
  }

  @override
  String get summaryDone => 'Done';

  @override
  String get summaryDoneForToday => 'Done for today';

  @override
  String summaryRoomForMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Room for more? $count new items are ready.',
      one: 'Room for more? 1 new item is ready.',
    );
    return '$_temp0';
  }

  @override
  String summaryLearnNew(int count) {
    return 'Learn $count new';
  }

  @override
  String get summaryGotIt => 'Got it';

  @override
  String get summaryNotYet => 'Not yet';
}
