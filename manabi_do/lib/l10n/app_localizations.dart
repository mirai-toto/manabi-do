import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('fr'),
  ];

  /// The name of the application
  ///
  /// In en, this message translates to:
  /// **'Manabi Do'**
  String get appTitle;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Learn Japanese · offline, at your pace'**
  String get tagline;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get signInWithApple;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest →'**
  String get continueAsGuest;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @sectionGrammar.
  ///
  /// In en, this message translates to:
  /// **'Grammar'**
  String get sectionGrammar;

  /// No description provided for @sectionCharacters.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get sectionCharacters;

  /// No description provided for @sectionVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get sectionVocabulary;

  /// No description provided for @tabHiragana.
  ///
  /// In en, this message translates to:
  /// **'Hiragana'**
  String get tabHiragana;

  /// No description provided for @tabKatakana.
  ///
  /// In en, this message translates to:
  /// **'Katakana'**
  String get tabKatakana;

  /// No description provided for @tabKanji.
  ///
  /// In en, this message translates to:
  /// **'Kanji'**
  String get tabKanji;

  /// No description provided for @kana.
  ///
  /// In en, this message translates to:
  /// **'Kana'**
  String get kana;

  /// No description provided for @skipKana.
  ///
  /// In en, this message translates to:
  /// **'Skip (exclude from practice)'**
  String get skipKana;

  /// No description provided for @skippedKana.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skippedKana;

  /// No description provided for @statusNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get statusNotStarted;

  /// No description provided for @chapterLocked.
  ///
  /// In en, this message translates to:
  /// **'Chapter locked'**
  String get chapterLocked;

  /// No description provided for @chapterLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Complete the previous chapter to unlock this one, or continue anyway.'**
  String get chapterLockedBody;

  /// No description provided for @groupLocked.
  ///
  /// In en, this message translates to:
  /// **'Group locked'**
  String get groupLocked;

  /// No description provided for @groupLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Complete the previous group to unlock this one, or continue anyway.'**
  String get groupLockedBody;

  /// No description provided for @lessonLocked.
  ///
  /// In en, this message translates to:
  /// **'Lesson locked'**
  String get lessonLocked;

  /// No description provided for @lessonLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Complete the previous lesson to unlock this one, or continue anyway.'**
  String get lessonLockedBody;

  /// No description provided for @chapterUnlockAnyway.
  ///
  /// In en, this message translates to:
  /// **'Unlock anyway'**
  String get chapterUnlockAnyway;

  /// No description provided for @exampleWords.
  ///
  /// In en, this message translates to:
  /// **'Example Words'**
  String get exampleWords;

  /// No description provided for @readings.
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get readings;

  /// No description provided for @difficultyLevel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty {level}'**
  String difficultyLevel(int level);

  /// No description provided for @chapterN.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String chapterN(String number);

  /// No description provided for @nLessons.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lesson} other{{count} lessons}}'**
  String nLessons(int count);

  /// No description provided for @lessonsProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} lessons'**
  String lessonsProgress(int done, int total);

  /// No description provided for @multipleChoice.
  ///
  /// In en, this message translates to:
  /// **'Multiple Choice'**
  String get multipleChoice;

  /// No description provided for @sentenceFillIn.
  ///
  /// In en, this message translates to:
  /// **'Sentence'**
  String get sentenceFillIn;

  /// No description provided for @sentenceFillInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Fill in the blank'**
  String get sentenceFillInPrompt;

  /// No description provided for @practice.
  ///
  /// In en, this message translates to:
  /// **'Practice →'**
  String get practice;

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete!'**
  String get sessionComplete;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @nextLesson.
  ///
  /// In en, this message translates to:
  /// **'Next lesson →'**
  String get nextLesson;

  /// No description provided for @lessonStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get lessonStart;

  /// No description provided for @lessonStateStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get lessonStateStarted;

  /// No description provided for @lessonStateKnown.
  ///
  /// In en, this message translates to:
  /// **'Known'**
  String get lessonStateKnown;

  /// No description provided for @lessonStateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get lessonStateUnknown;

  /// No description provided for @lessonStateLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get lessonStateLocked;

  /// No description provided for @markLessonAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get markLessonAsCompleted;

  /// No description provided for @lessonMarkedCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get lessonMarkedCompleted;

  /// No description provided for @dailyTraining.
  ///
  /// In en, this message translates to:
  /// **'Daily Training'**
  String get dailyTraining;

  /// No description provided for @writingPractice.
  ///
  /// In en, this message translates to:
  /// **'Writing Practice'**
  String get writingPractice;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next →'**
  String get next;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correct;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @missed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get missed;

  /// No description provided for @timeSpent.
  ///
  /// In en, this message translates to:
  /// **'Time spent'**
  String get timeSpent;

  /// No description provided for @flashcardDefaultPrompt.
  ///
  /// In en, this message translates to:
  /// **'What does this mean?'**
  String get flashcardDefaultPrompt;

  /// No description provided for @flashcardJapaneseQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do you say this in Japanese?'**
  String get flashcardJapaneseQuestion;

  /// No description provided for @tapToReveal.
  ///
  /// In en, this message translates to:
  /// **'Tap to reveal'**
  String get tapToReveal;

  /// No description provided for @tapToHide.
  ///
  /// In en, this message translates to:
  /// **'Tap to hide'**
  String get tapToHide;

  /// No description provided for @flashcardNotYet.
  ///
  /// In en, this message translates to:
  /// **'✗  Not yet'**
  String get flashcardNotYet;

  /// No description provided for @flashcardGotIt.
  ///
  /// In en, this message translates to:
  /// **'✓  Got it'**
  String get flashcardGotIt;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Vocab'**
  String get navVocabulary;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @greetingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s study some Japanese'**
  String get greetingSubtitle;

  /// No description provided for @streakLabel.
  ///
  /// In en, this message translates to:
  /// **'day streak'**
  String get streakLabel;

  /// No description provided for @streakSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep it up!'**
  String get streakSubtitle;

  /// No description provided for @todaysSession.
  ///
  /// In en, this message translates to:
  /// **'Today\'s session'**
  String get todaysSession;

  /// No description provided for @reviewsDueUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{review due} other{reviews due}}'**
  String reviewsDueUnit(int count);

  /// No description provided for @startReviews.
  ///
  /// In en, this message translates to:
  /// **'Start reviews'**
  String get startReviews;

  /// No description provided for @yourDecks.
  ///
  /// In en, this message translates to:
  /// **'Your decks'**
  String get yourDecks;

  /// No description provided for @keepLearning.
  ///
  /// In en, this message translates to:
  /// **'Keep learning'**
  String get keepLearning;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @nNewToday.
  ///
  /// In en, this message translates to:
  /// **'{count} new today'**
  String nNewToday(int count);

  /// No description provided for @nDue.
  ///
  /// In en, this message translates to:
  /// **'{count} due'**
  String nDue(int count);

  /// No description provided for @reviewNDue.
  ///
  /// In en, this message translates to:
  /// **'Review {count} due'**
  String reviewNDue(int count);

  /// No description provided for @lessonOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Lesson {index} of {total}'**
  String lessonOfTotal(int index, int total);

  /// No description provided for @strokeOrderPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'▶ Stroke order animation'**
  String get strokeOrderPlaceholder;

  /// No description provided for @strokeOrder.
  ///
  /// In en, this message translates to:
  /// **'Stroke Order'**
  String get strokeOrder;

  /// No description provided for @selectLevel.
  ///
  /// In en, this message translates to:
  /// **'Select a Level'**
  String get selectLevel;

  /// No description provided for @onyomi.
  ///
  /// In en, this message translates to:
  /// **'onyomi'**
  String get onyomi;

  /// No description provided for @kunyomi.
  ///
  /// In en, this message translates to:
  /// **'kunyomi'**
  String get kunyomi;

  /// No description provided for @noExampleWordsFound.
  ///
  /// In en, this message translates to:
  /// **'No example words found'**
  String get noExampleWordsFound;

  /// No description provided for @posNoun.
  ///
  /// In en, this message translates to:
  /// **'Noun'**
  String get posNoun;

  /// No description provided for @posVerb.
  ///
  /// In en, this message translates to:
  /// **'Verb'**
  String get posVerb;

  /// No description provided for @posAdverb.
  ///
  /// In en, this message translates to:
  /// **'Adverb'**
  String get posAdverb;

  /// No description provided for @posNaAdjective.
  ///
  /// In en, this message translates to:
  /// **'Na-adjective'**
  String get posNaAdjective;

  /// No description provided for @posIAdjective.
  ///
  /// In en, this message translates to:
  /// **'I-adjective'**
  String get posIAdjective;

  /// No description provided for @posNoAdjective.
  ///
  /// In en, this message translates to:
  /// **'No-adjective'**
  String get posNoAdjective;

  /// No description provided for @posExpression.
  ///
  /// In en, this message translates to:
  /// **'Expression'**
  String get posExpression;

  /// No description provided for @posConjunction.
  ///
  /// In en, this message translates to:
  /// **'Conjunction'**
  String get posConjunction;

  /// No description provided for @posInterjection.
  ///
  /// In en, this message translates to:
  /// **'Interjection'**
  String get posInterjection;

  /// No description provided for @posPronoun.
  ///
  /// In en, this message translates to:
  /// **'Pronoun'**
  String get posPronoun;

  /// No description provided for @posNumeral.
  ///
  /// In en, this message translates to:
  /// **'Numeral'**
  String get posNumeral;

  /// No description provided for @posPrefix.
  ///
  /// In en, this message translates to:
  /// **'Prefix'**
  String get posPrefix;

  /// No description provided for @posSuffix.
  ///
  /// In en, this message translates to:
  /// **'Suffix'**
  String get posSuffix;

  /// No description provided for @posParticle.
  ///
  /// In en, this message translates to:
  /// **'Particle'**
  String get posParticle;

  /// No description provided for @posCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get posCounter;

  /// No description provided for @posAuxiliaryVerb.
  ///
  /// In en, this message translates to:
  /// **'Aux. verb'**
  String get posAuxiliaryVerb;

  /// No description provided for @posAuxiliary.
  ///
  /// In en, this message translates to:
  /// **'Auxiliary'**
  String get posAuxiliary;

  /// No description provided for @posCopula.
  ///
  /// In en, this message translates to:
  /// **'Copula'**
  String get posCopula;

  /// No description provided for @posAuxiliaryAdjective.
  ///
  /// In en, this message translates to:
  /// **'Aux. adjective'**
  String get posAuxiliaryAdjective;

  /// No description provided for @posPreNounAdj.
  ///
  /// In en, this message translates to:
  /// **'Pre-noun adj.'**
  String get posPreNounAdj;

  /// No description provided for @posAdjIxClass.
  ///
  /// In en, this message translates to:
  /// **'Adj. (ii/yoi)'**
  String get posAdjIxClass;

  /// No description provided for @posPrenominalAdj.
  ///
  /// In en, this message translates to:
  /// **'Prenominal adj.'**
  String get posPrenominalAdj;

  /// No description provided for @posNounSuffix.
  ///
  /// In en, this message translates to:
  /// **'Noun suffix'**
  String get posNounSuffix;

  /// No description provided for @posNounPrefix.
  ///
  /// In en, this message translates to:
  /// **'Noun prefix'**
  String get posNounPrefix;

  /// No description provided for @posSuruSpecial.
  ///
  /// In en, this message translates to:
  /// **'Suru verb (special)'**
  String get posSuruSpecial;

  /// No description provided for @posSuruIrregular.
  ///
  /// In en, this message translates to:
  /// **'Suru verb (irreg.)'**
  String get posSuruIrregular;

  /// No description provided for @levelN5.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelN5;

  /// No description provided for @levelN4.
  ///
  /// In en, this message translates to:
  /// **'Elementary'**
  String get levelN4;

  /// No description provided for @levelN3.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get levelN3;

  /// No description provided for @levelN2.
  ///
  /// In en, this message translates to:
  /// **'Upper-Intermediate'**
  String get levelN2;

  /// No description provided for @levelN1.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get levelN1;

  /// No description provided for @vocabularyLevel1.
  ///
  /// In en, this message translates to:
  /// **'Most common'**
  String get vocabularyLevel1;

  /// No description provided for @vocabularyLevel2.
  ///
  /// In en, this message translates to:
  /// **'Very common'**
  String get vocabularyLevel2;

  /// No description provided for @vocabularyLevel3.
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get vocabularyLevel3;

  /// No description provided for @vocabularyLevel4.
  ///
  /// In en, this message translates to:
  /// **'Uncommon'**
  String get vocabularyLevel4;

  /// No description provided for @vocabularyLevel5.
  ///
  /// In en, this message translates to:
  /// **'Rare'**
  String get vocabularyLevel5;

  /// No description provided for @meaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get meaning;

  /// No description provided for @nMeanings.
  ///
  /// In en, this message translates to:
  /// **'{count} meanings'**
  String nMeanings(int count);

  /// No description provided for @showNMoreMeanings.
  ///
  /// In en, this message translates to:
  /// **'Show {count} more'**
  String showNMoreMeanings(int count);

  /// No description provided for @exampleSentences.
  ///
  /// In en, this message translates to:
  /// **'In a sentence'**
  String get exampleSentences;

  /// Shown when content has no translation in the reader's language and English is used instead.
  ///
  /// In en, this message translates to:
  /// **'No {language} translation for this yet, so the English is shown.'**
  String translationFallbackNotice(String language);

  /// No description provided for @meaningsInEnglish.
  ///
  /// In en, this message translates to:
  /// **'In English'**
  String get meaningsInEnglish;

  /// Shown when the reader's language collapses many senses into one.
  ///
  /// In en, this message translates to:
  /// **'{language} has one entry for this word, so the English senses are shown too.'**
  String translationCoarseNotice(String language);

  /// No description provided for @writtenWith.
  ///
  /// In en, this message translates to:
  /// **'Written with'**
  String get writtenWith;

  /// No description provided for @youCanRead.
  ///
  /// In en, this message translates to:
  /// **'You can read'**
  String get youCanRead;

  /// No description provided for @ofWrittenJapanese.
  ///
  /// In en, this message translates to:
  /// **'of everything written in Japanese'**
  String get ofWrittenJapanese;

  /// No description provided for @coverageAtLeast.
  ///
  /// In en, this message translates to:
  /// **'at least {percent}%'**
  String coverageAtLeast(int percent);

  /// No description provided for @finishThisLevel.
  ///
  /// In en, this message translates to:
  /// **'Finish this level'**
  String get finishThisLevel;

  /// No description provided for @levelReaches.
  ///
  /// In en, this message translates to:
  /// **'readable, from {count} words'**
  String levelReaches(int count);

  /// No description provided for @vocabularyLevels.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get vocabularyLevels;

  /// No description provided for @charactersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Kana · Kanji N5–N1 · {total} kana'**
  String charactersSubtitle(int total);

  /// No description provided for @charactersSubtitleShort.
  ///
  /// In en, this message translates to:
  /// **'Kana · Kanji N5–N1'**
  String get charactersSubtitleShort;

  /// No description provided for @nKanji.
  ///
  /// In en, this message translates to:
  /// **'{count} kanji'**
  String nKanji(int count);

  /// No description provided for @kanaRowVowels.
  ///
  /// In en, this message translates to:
  /// **'Vowels'**
  String get kanaRowVowels;

  /// No description provided for @settingsResetProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset all progress'**
  String get settingsResetProgress;

  /// No description provided for @resetProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset all progress?'**
  String get resetProgressTitle;

  /// No description provided for @resetProgressBody.
  ///
  /// In en, this message translates to:
  /// **'All SRS cards will be permanently deleted, and the app will start again from the welcome screens.'**
  String get resetProgressBody;

  /// No description provided for @resetKanaTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset this kana?'**
  String get resetKanaTitle;

  /// No description provided for @resetKanjiTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset this kanji?'**
  String get resetKanjiTitle;

  /// No description provided for @resetKanaBody.
  ///
  /// In en, this message translates to:
  /// **'SRS data for this character will be permanently deleted.'**
  String get resetKanaBody;

  /// No description provided for @resetCharacterProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset this character\'s progress'**
  String get resetCharacterProgress;

  /// No description provided for @resetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @settingsPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get settingsPractice;

  /// No description provided for @settingsExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get settingsExercises;

  /// No description provided for @settingsStudyScopeNote.
  ///
  /// In en, this message translates to:
  /// **'Applies to every graded session.'**
  String get settingsStudyScopeNote;

  /// No description provided for @settingsHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Home screen'**
  String get settingsHomeScreen;

  /// No description provided for @settingsHomeScreenHint.
  ///
  /// In en, this message translates to:
  /// **'Turn a section off to hide it from Home and stop its daily reviews.'**
  String get settingsHomeScreenHint;

  /// No description provided for @settingsApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsApp;

  /// No description provided for @settingsHomeAll.
  ///
  /// In en, this message translates to:
  /// **'All sections'**
  String get settingsHomeAll;

  /// No description provided for @settingsHomeNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get settingsHomeNone;

  /// No description provided for @settingsPracticeNewCharacters.
  ///
  /// In en, this message translates to:
  /// **'New characters per day'**
  String get settingsPracticeNewCharacters;

  /// No description provided for @settingsPracticeNewVocabulary.
  ///
  /// In en, this message translates to:
  /// **'New vocabulary per day'**
  String get settingsPracticeNewVocabulary;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsSendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get settingsSendFeedback;

  /// No description provided for @feedbackEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Manabi Do feedback'**
  String get feedbackEmailSubject;

  /// No description provided for @feedbackEmailBodyHint.
  ///
  /// In en, this message translates to:
  /// **'What works, what doesn\'t, and what\'s missing.'**
  String get feedbackEmailBodyHint;

  /// No description provided for @feedbackNoMailApp.
  ///
  /// In en, this message translates to:
  /// **'No email app found. Address: {email}'**
  String feedbackNoMailApp(String email);

  /// No description provided for @feedbackAddressCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get feedbackAddressCopied;

  /// No description provided for @settingsSupportDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Support development'**
  String get settingsSupportDeveloper;

  /// No description provided for @supportNoBrowser.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link. {url}'**
  String supportNoBrowser(String url);

  /// No description provided for @supportLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get supportLinkCopied;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// No description provided for @aboutDataSources.
  ///
  /// In en, this message translates to:
  /// **'Data sources'**
  String get aboutDataSources;

  /// No description provided for @aboutDataSourcesIntro.
  ///
  /// In en, this message translates to:
  /// **'The app\'s words, kanji, sentences and frequency data all come from outside sources. Each one is named here with the licence it asks for.'**
  String get aboutDataSourcesIntro;

  /// No description provided for @aboutEdrdgNotice.
  ///
  /// In en, this message translates to:
  /// **'This app uses JMdict and KANJIDIC2, published by the Electronic Dictionary Research and Development Group (EDRDG) under a Creative Commons Attribution-ShareAlike 4.0 International licence.'**
  String get aboutEdrdgNotice;

  /// No description provided for @aboutEdrdgLink.
  ///
  /// In en, this message translates to:
  /// **'edrdg.org'**
  String get aboutEdrdgLink;

  /// No description provided for @aboutKanjiVgNotice.
  ///
  /// In en, this message translates to:
  /// **'Kanji stroke order diagrams use KanjiVG by Ulrich Apel, licensed under Creative Commons Attribution-ShareAlike 3.0 Unported.'**
  String get aboutKanjiVgNotice;

  /// No description provided for @aboutKanjiVgLink.
  ///
  /// In en, this message translates to:
  /// **'kanjivg.tagaini.net'**
  String get aboutKanjiVgLink;

  /// No description provided for @aboutTatoebaNotice.
  ///
  /// In en, this message translates to:
  /// **'Example sentences are sourced from Tatoeba (tatoeba.org), a community-built multilingual corpus, licensed under Creative Commons Attribution 2.0.'**
  String get aboutTatoebaNotice;

  /// No description provided for @aboutTatoebaLink.
  ///
  /// In en, this message translates to:
  /// **'tatoeba.org'**
  String get aboutTatoebaLink;

  /// No description provided for @aboutWallerNotice.
  ///
  /// In en, this message translates to:
  /// **'Kanji difficulty levels come from davidluzgouveia/kanji-data, built on the JLPT vocabulary and kanji lists compiled by Jonathan Waller, licensed under Creative Commons Attribution. His vocabulary lists also set the word levels in versions before 24.'**
  String get aboutWallerNotice;

  /// No description provided for @aboutWallerLink.
  ///
  /// In en, this message translates to:
  /// **'tanos.co.uk'**
  String get aboutWallerLink;

  /// No description provided for @aboutJanomeNotice.
  ///
  /// In en, this message translates to:
  /// **'Example sentences are chosen with Janome, a Japanese morphological analyser, licensed under the Apache License 2.0. It decides which words a sentence really contains.'**
  String get aboutJanomeNotice;

  /// No description provided for @aboutJanomeLink.
  ///
  /// In en, this message translates to:
  /// **'mocobeta.github.io/janome'**
  String get aboutJanomeLink;

  /// No description provided for @aboutBccwjNotice.
  ///
  /// In en, this message translates to:
  /// **'Word difficulty, the vocabulary levels and the share of written Japanese each study group covers are all calculated from word frequency in the Balanced Corpus of Contemporary Written Japanese, published by the National Institute for Japanese Language and Linguistics (NINJAL).'**
  String get aboutBccwjNotice;

  /// No description provided for @aboutBccwjLink.
  ///
  /// In en, this message translates to:
  /// **'clrd.ninjal.ac.jp'**
  String get aboutBccwjLink;

  /// No description provided for @aboutOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open source licenses'**
  String get aboutOpenSourceLicenses;

  /// No description provided for @practiceSessionDone.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get practiceSessionDone;

  /// No description provided for @practiceReviewed.
  ///
  /// In en, this message translates to:
  /// **'{count} reviewed'**
  String practiceReviewed(int count);

  /// No description provided for @practiceGotIt.
  ///
  /// In en, this message translates to:
  /// **'{count} got it'**
  String practiceGotIt(int count);

  /// No description provided for @practiceNotYet.
  ///
  /// In en, this message translates to:
  /// **'{count} not yet'**
  String practiceNotYet(int count);

  /// No description provided for @practiceEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review · come back tomorrow!'**
  String get practiceEmpty;

  /// No description provided for @practiceDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get practiceDone;

  /// No description provided for @quitPracticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave session?'**
  String get quitPracticeTitle;

  /// No description provided for @quitPracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Your remaining items won\'t be reviewed.'**
  String get quitPracticeBody;

  /// No description provided for @quit.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get quit;

  /// No description provided for @drawingPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice Drawing'**
  String get drawingPractice;

  /// No description provided for @selfAssessQuestion.
  ///
  /// In en, this message translates to:
  /// **'Did you get it right?'**
  String get selfAssessQuestion;

  /// No description provided for @ratingAgain.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get ratingAgain;

  /// No description provided for @ratingHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get ratingHard;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ratingGood;

  /// No description provided for @ratingEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get ratingEasy;

  /// No description provided for @drawingReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get drawingReference;

  /// No description provided for @drawingYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get drawingYourAnswer;

  /// No description provided for @drawingCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get drawingCheck;

  /// No description provided for @drawingUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get drawingUndo;

  /// No description provided for @drawingClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get drawingClear;

  /// No description provided for @drawingHint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get drawingHint;

  /// No description provided for @drawingStrokeCount.
  ///
  /// In en, this message translates to:
  /// **'{count} strokes'**
  String drawingStrokeCount(int count);

  /// No description provided for @drawingMistakeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Perfect!} one{1 mistake} other{{count} mistakes}}'**
  String drawingMistakeCount(int count);

  /// No description provided for @mcqSelectKanaReading.
  ///
  /// In en, this message translates to:
  /// **'What is the reading of this kana?'**
  String get mcqSelectKanaReading;

  /// No description provided for @mcqSelectMeaning.
  ///
  /// In en, this message translates to:
  /// **'What does this kanji mean?'**
  String get mcqSelectMeaning;

  /// No description provided for @mcqSelectWordMeaning.
  ///
  /// In en, this message translates to:
  /// **'What does this word mean?'**
  String get mcqSelectWordMeaning;

  /// No description provided for @mcqSelectKanji.
  ///
  /// In en, this message translates to:
  /// **'Select the kanji for: \"{meaning}\"'**
  String mcqSelectKanji(String meaning);

  /// No description provided for @srsStateNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get srsStateNew;

  /// No description provided for @srsStateLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get srsStateLearning;

  /// No description provided for @srsStateApprentice.
  ///
  /// In en, this message translates to:
  /// **'Apprentice'**
  String get srsStateApprentice;

  /// No description provided for @srsStateFamiliar.
  ///
  /// In en, this message translates to:
  /// **'Familiar'**
  String get srsStateFamiliar;

  /// No description provided for @srsStateMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get srsStateMastered;

  /// No description provided for @srsStateExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get srsStateExpert;

  /// No description provided for @srsDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get srsDueToday;

  /// No description provided for @srsDueIn.
  ///
  /// In en, this message translates to:
  /// **'Due in {days}d'**
  String srsDueIn(int days);

  /// Hint on a search result card that tapping it opens the word
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openWord;

  /// No description provided for @nWords.
  ///
  /// In en, this message translates to:
  /// **'{count} words'**
  String nWords(int count);

  /// No description provided for @vocabularySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{total} words to discover'**
  String vocabularySubtitle(int total);

  /// No description provided for @vocabularySubtitleShort.
  ///
  /// In en, this message translates to:
  /// **'Words to discover'**
  String get vocabularySubtitleShort;

  /// No description provided for @nNew.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String nNew(int count);

  /// No description provided for @reviewsDueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to start your session'**
  String get reviewsDueSubtitle;

  /// No description provided for @reviewNow.
  ///
  /// In en, this message translates to:
  /// **'Review now'**
  String get reviewNow;

  /// No description provided for @studyNow.
  ///
  /// In en, this message translates to:
  /// **'Study now'**
  String get studyNow;

  /// No description provided for @reviewAndStudy.
  ///
  /// In en, this message translates to:
  /// **'Review & study'**
  String get reviewAndStudy;

  /// No description provided for @viewDetail.
  ///
  /// In en, this message translates to:
  /// **'View detail'**
  String get viewDetail;

  /// No description provided for @sessionReview.
  ///
  /// In en, this message translates to:
  /// **'Session review'**
  String get sessionReview;

  /// No description provided for @reviewClozePrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose the word that fits the sentence'**
  String get reviewClozePrompt;

  /// No description provided for @sessionReviewEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t answered anything yet.'**
  String get sessionReviewEmpty;

  /// No description provided for @sessionReviewCount.
  ///
  /// In en, this message translates to:
  /// **'{answered} of {total}'**
  String sessionReviewCount(int answered, int total);

  /// No description provided for @sessionReviewYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get sessionReviewYourAnswer;

  /// No description provided for @sessionReviewCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get sessionReviewCorrectAnswer;

  /// No description provided for @sessionReviewChangeGrade.
  ///
  /// In en, this message translates to:
  /// **'Change the grade'**
  String get sessionReviewChangeGrade;

  /// No description provided for @sessionReviewShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all {count} meanings'**
  String sessionReviewShowAll(int count);

  /// No description provided for @sessionReviewShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get sessionReviewShowLess;

  /// No description provided for @ratingIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect'**
  String get ratingIncorrect;

  /// No description provided for @ratingCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get ratingCorrect;

  /// No description provided for @reviewKindKanjiWriting.
  ///
  /// In en, this message translates to:
  /// **'Kanji · writing'**
  String get reviewKindKanjiWriting;

  /// No description provided for @reviewKindVocabularySentence.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary · sentence'**
  String get reviewKindVocabularySentence;

  /// No description provided for @reviewDrawPrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the kanji for: {meaning}'**
  String reviewDrawPrompt(String meaning);

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up!'**
  String get allCaughtUp;

  /// No description provided for @allCaughtUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Come back later for more reviews'**
  String get allCaughtUpSubtitle;

  /// No description provided for @grammarChapters.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get grammarChapters;

  /// No description provided for @japaneseBasics.
  ///
  /// In en, this message translates to:
  /// **'Japanese Basics'**
  String get japaneseBasics;

  /// No description provided for @japaneseBasicsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Language fundamentals'**
  String get japaneseBasicsSubtitle;

  /// No description provided for @grammarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Basics & JLPT N5–N1'**
  String get grammarSubtitle;

  /// No description provided for @searchKanji.
  ///
  /// In en, this message translates to:
  /// **'Search kanji'**
  String get searchKanji;

  /// No description provided for @searchKanjiHint.
  ///
  /// In en, this message translates to:
  /// **'Kanji, reading, or meaning…'**
  String get searchKanjiHint;

  /// No description provided for @searchKanjiPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search by kanji, reading, or meaning'**
  String get searchKanjiPrompt;

  /// No description provided for @searchVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Search vocabulary'**
  String get searchVocabulary;

  /// No description provided for @searchVocabularyHint.
  ///
  /// In en, this message translates to:
  /// **'Word, reading, or meaning…'**
  String get searchVocabularyHint;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @groupN.
  ///
  /// In en, this message translates to:
  /// **'Group {n}'**
  String groupN(int n);

  /// No description provided for @practiceSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice settings'**
  String get practiceSettingsTitle;

  /// No description provided for @practiceSettingsRecognition.
  ///
  /// In en, this message translates to:
  /// **'Recognition'**
  String get practiceSettingsRecognition;

  /// No description provided for @recognitionStrict.
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get recognitionStrict;

  /// No description provided for @recognitionNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get recognitionNormal;

  /// No description provided for @recognitionLenient.
  ///
  /// In en, this message translates to:
  /// **'Lenient'**
  String get recognitionLenient;

  /// No description provided for @practiceSettingsSessionLength.
  ///
  /// In en, this message translates to:
  /// **'Free practice length'**
  String get practiceSettingsSessionLength;

  /// No description provided for @practiceSettingsMcqChoices.
  ///
  /// In en, this message translates to:
  /// **'Options per question'**
  String get practiceSettingsMcqChoices;

  /// No description provided for @sessionLengthHint.
  ///
  /// In en, this message translates to:
  /// **'Takes effect next session'**
  String get sessionLengthHint;

  /// No description provided for @practiceSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get practiceSettingsHint;

  /// No description provided for @hintMeaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get hintMeaning;

  /// No description provided for @hintReadings.
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get hintReadings;

  /// No description provided for @hintBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get hintBoth;

  /// No description provided for @ghostKanjiLabel.
  ///
  /// In en, this message translates to:
  /// **'Ghost kanji'**
  String get ghostKanjiLabel;

  /// No description provided for @ghostKanjiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show kanji outline while drawing'**
  String get ghostKanjiSubtitle;

  /// No description provided for @snapToReferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Snap to reference'**
  String get snapToReferenceLabel;

  /// No description provided for @snapToReferenceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Replace correct strokes with clean reference'**
  String get snapToReferenceSubtitle;

  /// No description provided for @showStrokeCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Show stroke count'**
  String get showStrokeCountLabel;

  /// No description provided for @showStrokeCountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Display number of strokes as a hint'**
  String get showStrokeCountSubtitle;

  /// No description provided for @autoAdvanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto-advance'**
  String get autoAdvanceLabel;

  /// No description provided for @autoAdvanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Move on automatically, scoring each answer for you'**
  String get autoAdvanceSubtitle;

  /// No description provided for @hintUsedFeedback.
  ///
  /// In en, this message translates to:
  /// **'Hint used · marked as missed'**
  String get hintUsedFeedback;

  /// No description provided for @flashcardPractice.
  ///
  /// In en, this message translates to:
  /// **'Flashcard'**
  String get flashcardPractice;

  /// No description provided for @mcqPractice.
  ///
  /// In en, this message translates to:
  /// **'Multiple Choice'**
  String get mcqPractice;

  /// No description provided for @freePractice.
  ///
  /// In en, this message translates to:
  /// **'Free Practice'**
  String get freePractice;

  /// No description provided for @sentencePractice.
  ///
  /// In en, this message translates to:
  /// **'Sentences'**
  String get sentencePractice;

  /// No description provided for @sentenceSettingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sentence exercise'**
  String get sentenceSettingsLabel;

  /// No description provided for @showMcqFuriganaLabel.
  ///
  /// In en, this message translates to:
  /// **'Furigana in prompt'**
  String get showMcqFuriganaLabel;

  /// No description provided for @showMcqFuriganaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show reading above kanji in the Japanese word'**
  String get showMcqFuriganaSubtitle;

  /// No description provided for @showSentenceFuriganaLabel.
  ///
  /// In en, this message translates to:
  /// **'Furigana in question'**
  String get showSentenceFuriganaLabel;

  /// No description provided for @showSentenceFuriganaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show reading above kanji in the sentence'**
  String get showSentenceFuriganaSubtitle;

  /// No description provided for @showChoiceFuriganaLabel.
  ///
  /// In en, this message translates to:
  /// **'Furigana in choices'**
  String get showChoiceFuriganaLabel;

  /// No description provided for @showChoiceFuriganaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show reading above kanji in answer options'**
  String get showChoiceFuriganaSubtitle;

  /// No description provided for @translationModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translationModeLabel;

  /// No description provided for @translationModeAlways.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get translationModeAlways;

  /// No description provided for @translationModeOnDemand.
  ///
  /// In en, this message translates to:
  /// **'Button'**
  String get translationModeOnDemand;

  /// No description provided for @translationModeNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get translationModeNever;

  /// No description provided for @nativeTranslationOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'My language only'**
  String get nativeTranslationOnlyLabel;

  /// No description provided for @nativeTranslationOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skip sentences with no translation in your language'**
  String get nativeTranslationOnlySubtitle;

  /// No description provided for @japanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get japanese;

  /// No description provided for @copyJapanese.
  ///
  /// In en, this message translates to:
  /// **'Copy Japanese'**
  String get copyJapanese;

  /// No description provided for @copyTranslation.
  ///
  /// In en, this message translates to:
  /// **'Copy translation'**
  String get copyTranslation;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copiedToClipboard;

  /// No description provided for @kanjiInSentence.
  ///
  /// In en, this message translates to:
  /// **'Kanji in this sentence'**
  String get kanjiInSentence;

  /// Heading over the taught words a sentence contains
  ///
  /// In en, this message translates to:
  /// **'Words in this sentence'**
  String get wordsInSentence;

  /// Under a word found in a sentence: the inflected form the sentence uses, e.g. 'as 戻ります'
  ///
  /// In en, this message translates to:
  /// **'as {form}'**
  String writtenAs(String form);

  /// No description provided for @viewSentence.
  ///
  /// In en, this message translates to:
  /// **'View sentence'**
  String get viewSentence;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @grammarPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get grammarPractice;

  /// No description provided for @grammarMcqPrompt.
  ///
  /// In en, this message translates to:
  /// **'What does this sentence mean?'**
  String get grammarMcqPrompt;

  /// No description provided for @grammarBuilderPrompt.
  ///
  /// In en, this message translates to:
  /// **'Arrange the sentence'**
  String get grammarBuilderPrompt;

  /// No description provided for @grammarErrorDetectionPrompt.
  ///
  /// In en, this message translates to:
  /// **'Which sentence is correct?'**
  String get grammarErrorDetectionPrompt;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No description provided for @showExampleLabel.
  ///
  /// In en, this message translates to:
  /// **'Show example'**
  String get showExampleLabel;

  /// No description provided for @showExampleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Display an example sentence on vocabulary and grammar flashcards'**
  String get showExampleSubtitle;

  /// No description provided for @speakPronunciation.
  ///
  /// In en, this message translates to:
  /// **'Play pronunciation'**
  String get speakPronunciation;

  /// No description provided for @settingsDetailedGrading.
  ///
  /// In en, this message translates to:
  /// **'Detailed grading'**
  String get settingsDetailedGrading;

  /// No description provided for @settingsDetailedGradingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Grade with Again / Hard / Good / Easy instead of just Not yet / Got it'**
  String get settingsDetailedGradingSubtitle;

  /// No description provided for @replayStrokeOrder.
  ///
  /// In en, this message translates to:
  /// **'Replay stroke order'**
  String get replayStrokeOrder;

  /// No description provided for @increaseSetting.
  ///
  /// In en, this message translates to:
  /// **'Increase {label}'**
  String increaseSetting(String label);

  /// No description provided for @decreaseSetting.
  ///
  /// In en, this message translates to:
  /// **'Decrease {label}'**
  String decreaseSetting(String label);

  /// No description provided for @deckCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'Caught up'**
  String get deckCaughtUp;

  /// No description provided for @deckNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get deckNotStarted;

  /// No description provided for @deckContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get deckContinue;

  /// No description provided for @onboardingWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get onboardingWelcome;

  /// No description provided for @onboardingLanguageBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the language you want meanings and lessons in. You can change it later in Settings.'**
  String get onboardingLanguageBody;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingHookTitle.
  ///
  /// In en, this message translates to:
  /// **'750 words is half of it'**
  String get onboardingHookTitle;

  /// No description provided for @onboardingHookBody.
  ///
  /// In en, this message translates to:
  /// **'Words are taught in the order people actually write them, measured against 18 million words of Japanese. The first level alone covers half of everything written.'**
  String get onboardingHookBody;

  /// Label beside a coverage bar on the onboarding hook screen.
  ///
  /// In en, this message translates to:
  /// **'Level {level} · {count} words'**
  String onboardingLevelWords(int level, int count);

  /// No description provided for @onboardingStudyTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you want to learn?'**
  String get onboardingStudyTitle;

  /// No description provided for @onboardingStudyBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on what you want on your home screen. Nothing is locked — you can add the rest whenever.'**
  String get onboardingStudyBody;

  /// No description provided for @onboardingPaceTitle.
  ///
  /// In en, this message translates to:
  /// **'How much a day?'**
  String get onboardingPaceTitle;

  /// No description provided for @onboardingPaceBody.
  ///
  /// In en, this message translates to:
  /// **'New items per day. Reviews come on top, and they settle once you have a few days behind you.'**
  String get onboardingPaceBody;

  /// Rough daily time estimate from the chosen pace.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} minutes a day'**
  String onboardingPaceEstimate(int minutes);

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start learning'**
  String get onboardingStart;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Set it up later'**
  String get onboardingSkip;

  /// No description provided for @onboardingPickOne.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one to carry on.'**
  String get onboardingPickOne;

  /// No description provided for @durationMinutesSeconds.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String durationMinutesSeconds(int minutes, int seconds);

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String durationSeconds(int seconds);

  /// Short interval under a grade button.
  ///
  /// In en, this message translates to:
  /// **'{n}m'**
  String intervalMinutes(int n);

  /// Short interval under a grade button.
  ///
  /// In en, this message translates to:
  /// **'{n}h'**
  String intervalHours(int n);

  /// Short interval under a grade button.
  ///
  /// In en, this message translates to:
  /// **'{n}d'**
  String intervalDays(int n);

  /// Short interval under a grade button.
  ///
  /// In en, this message translates to:
  /// **'{n}mo'**
  String intervalMonths(int n);

  /// Shown in place of content that failed to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this. Try again later.'**
  String get loadError;

  /// Home-screen widget: when the next review falls due. The widget fills in {time} itself.
  ///
  /// In en, this message translates to:
  /// **'Next at {time}'**
  String widgetNextReview(String time);

  /// No description provided for @widgetKanjiOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Kanji of the day'**
  String get widgetKanjiOfTheDay;

  /// No description provided for @widgetResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get widgetResume;

  /// No description provided for @widgetAllLessonsRead.
  ///
  /// In en, this message translates to:
  /// **'Every lesson read'**
  String get widgetAllLessonsRead;

  /// No description provided for @widgetActivityRange.
  ///
  /// In en, this message translates to:
  /// **'Last 20 weeks'**
  String get widgetActivityRange;

  /// No description provided for @widgetLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get widgetLess;

  /// No description provided for @widgetMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get widgetMore;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Study reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'A daily nudge when reviews are waiting'**
  String get reminderChannelDescription;

  /// No description provided for @reminderDueTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} review due} other{{count} reviews due}}'**
  String reminderDueTitle(int count);

  /// No description provided for @reminderDueBody.
  ///
  /// In en, this message translates to:
  /// **'A few minutes now keeps them fresh'**
  String get reminderDueBody;

  /// No description provided for @reminderStreakBody.
  ///
  /// In en, this message translates to:
  /// **'Keep your {days}-day streak going'**
  String reminderStreakBody(int days);

  /// No description provided for @reminderStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your {days}-day streak'**
  String reminderStreakTitle(int days);

  /// No description provided for @reminderStreakOnlyBody.
  ///
  /// In en, this message translates to:
  /// **'One short session today keeps it going'**
  String get reminderStreakOnlyBody;

  /// No description provided for @settingsReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// No description provided for @settingsDailyReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get settingsDailyReminder;

  /// No description provided for @settingsReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get settingsReminderTime;

  /// No description provided for @settingsRemindersNote.
  ///
  /// In en, this message translates to:
  /// **'Sent only when reviews are due or your streak is at risk.'**
  String get settingsRemindersNote;

  /// No description provided for @remindersBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off for Manabi Do.'**
  String get remindersBlocked;

  /// No description provided for @remindersOpenSystemSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get remindersOpenSystemSettings;

  /// No description provided for @onboardingRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'A daily reminder?'**
  String get onboardingRemindersTitle;

  /// No description provided for @onboardingRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'One notification a day, only when reviews are waiting or your streak is at risk. You can change it in Settings at any time.'**
  String get onboardingRemindersBody;

  /// No description provided for @onboardingRemindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get onboardingRemindMe;

  /// No description provided for @onboardingNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get onboardingNotNow;

  /// No description provided for @onboardingReminderAt.
  ///
  /// In en, this message translates to:
  /// **'Every day at {time}'**
  String onboardingReminderAt(String time);

  /// No description provided for @settingsColourTheme.
  ///
  /// In en, this message translates to:
  /// **'Colour theme'**
  String get settingsColourTheme;

  /// No description provided for @summarySessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get summarySessionComplete;

  /// No description provided for @summaryPracticeComplete.
  ///
  /// In en, this message translates to:
  /// **'Practice complete'**
  String get summaryPracticeComplete;

  /// No description provided for @summaryReviewedTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 card reviewed} other{{count} cards reviewed}}'**
  String summaryReviewedTitle(int count);

  /// No description provided for @summaryAllDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s reviews are done'**
  String get summaryAllDoneTitle;

  /// No description provided for @summaryPracticeTitle.
  ///
  /// In en, this message translates to:
  /// **'{got} of {total} right'**
  String summaryPracticeTitle(int got, int total);

  /// No description provided for @summaryMetaMixed.
  ///
  /// In en, this message translates to:
  /// **'{time} · {remembered} remembered, {again} to look at again'**
  String summaryMetaMixed(String time, int remembered, int again);

  /// No description provided for @summaryMetaPerfect.
  ///
  /// In en, this message translates to:
  /// **'{time} · every one remembered'**
  String summaryMetaPerfect(String time);

  /// No description provided for @practiceModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice mode: not recorded'**
  String get practiceModeTitle;

  /// No description provided for @practiceModeBody.
  ///
  /// In en, this message translates to:
  /// **'Train as much as you like. Your review schedule only moves with today\'s reviews on Home.'**
  String get practiceModeBody;

  /// No description provided for @practiceModeGoToReviews.
  ///
  /// In en, this message translates to:
  /// **'Go to today\'s reviews'**
  String get practiceModeGoToReviews;

  /// No description provided for @summaryFreePracticeNote.
  ///
  /// In en, this message translates to:
  /// **'Free practice. Nothing here changes your review schedule.'**
  String get summaryFreePracticeNote;

  /// No description provided for @summaryStreak.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{1-day streak} other{{days}-day streak}}'**
  String summaryStreak(int days);

  /// No description provided for @summaryStreakToday.
  ///
  /// In en, this message translates to:
  /// **'Today counts. Come back tomorrow to make it {days}.'**
  String summaryStreakToday(int days);

  /// No description provided for @summaryHowItWent.
  ///
  /// In en, this message translates to:
  /// **'How it went'**
  String get summaryHowItWent;

  /// No description provided for @summaryLookAgain.
  ///
  /// In en, this message translates to:
  /// **'Look again'**
  String get summaryLookAgain;

  /// No description provided for @summaryAllAnswers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{See the answer} other{All {count} answers}}'**
  String summaryAllAnswers(int count);

  /// No description provided for @summaryYouChose.
  ///
  /// In en, this message translates to:
  /// **'You chose'**
  String get summaryYouChose;

  /// No description provided for @summaryHardNote.
  ///
  /// In en, this message translates to:
  /// **'Right, but it took a moment'**
  String get summaryHardNote;

  /// No description provided for @summaryComingBack.
  ///
  /// In en, this message translates to:
  /// **'Coming back'**
  String get summaryComingBack;

  /// No description provided for @summaryLaterToday.
  ///
  /// In en, this message translates to:
  /// **'later today'**
  String get summaryLaterToday;

  /// No description provided for @summaryTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get summaryTomorrow;

  /// No description provided for @summaryLater.
  ///
  /// In en, this message translates to:
  /// **'later'**
  String get summaryLater;

  /// No description provided for @summaryNextAt.
  ///
  /// In en, this message translates to:
  /// **'next at {time}'**
  String summaryNextAt(String time);

  /// No description provided for @summaryNextTomorrow.
  ///
  /// In en, this message translates to:
  /// **'next tomorrow at {time}'**
  String summaryNextTomorrow(String time);

  /// No description provided for @summaryNextOn.
  ///
  /// In en, this message translates to:
  /// **'next on {time}'**
  String summaryNextOn(String time);

  /// No description provided for @summaryStillDue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 review is still due today} other{{count} reviews are still due today}}'**
  String summaryStillDue(int count);

  /// No description provided for @summaryContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue reviews'**
  String get summaryContinue;

  /// No description provided for @summaryPracticeMistakes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Practice it again} other{Practice the {count} again}}'**
  String summaryPracticeMistakes(int count);

  /// No description provided for @summaryPracticeAll.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Practice it again} other{All {count} again}}'**
  String summaryPracticeAll(int count);

  /// No description provided for @summaryDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get summaryDone;

  /// No description provided for @summaryDoneForToday.
  ///
  /// In en, this message translates to:
  /// **'Done for today'**
  String get summaryDoneForToday;

  /// No description provided for @summaryRoomForMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Room for more? 1 new item is ready.} other{Room for more? {count} new items are ready.}}'**
  String summaryRoomForMore(int count);

  /// No description provided for @summaryLearnNew.
  ///
  /// In en, this message translates to:
  /// **'Learn {count} new'**
  String summaryLearnNew(int count);

  /// No description provided for @summaryGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get summaryGotIt;

  /// No description provided for @summaryNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get summaryNotYet;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
