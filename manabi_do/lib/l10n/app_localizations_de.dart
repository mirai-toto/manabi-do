// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Manabi Do';

  @override
  String get tagline => 'Japanisch lernen · offline, in deinem Tempo';

  @override
  String get signInWithGoogle => 'Mit Google anmelden';

  @override
  String get signInWithApple => 'Mit Apple anmelden';

  @override
  String get continueAsGuest => 'Als Gast fortfahren →';

  @override
  String get or => 'oder';

  @override
  String get sectionGrammar => 'Grammatik';

  @override
  String get sectionCharacters => 'Zeichen';

  @override
  String get sectionVocabulary => 'Vokabular';

  @override
  String get tabHiragana => 'Hiragana';

  @override
  String get tabKatakana => 'Katakana';

  @override
  String get tabKanji => 'Kanji';

  @override
  String get kana => 'Kana';

  @override
  String get skipKana => 'Überspringen (aus Übung ausschließen)';

  @override
  String get skippedKana => 'Übersprungen';

  @override
  String get statusNotStarted => 'Nicht begonnen';

  @override
  String get chapterLocked => 'Kapitel gesperrt';

  @override
  String get chapterLockedBody =>
      'Schließe das vorherige Kapitel ab, um dieses freizuschalten, oder mach trotzdem weiter.';

  @override
  String get groupLocked => 'Gruppe gesperrt';

  @override
  String get groupLockedBody =>
      'Schließe die vorherige Gruppe ab, um diese freizuschalten, oder mach trotzdem weiter.';

  @override
  String get lessonLocked => 'Lektion gesperrt';

  @override
  String get lessonLockedBody =>
      'Schließe die vorherige Lektion ab, um diese freizuschalten, oder mach trotzdem weiter.';

  @override
  String get chapterUnlockAnyway => 'Trotzdem freischalten';

  @override
  String get exampleWords => 'Beispielwörter';

  @override
  String get readings => 'Lesungen';

  @override
  String difficultyLevel(int level) {
    return 'Schwierigkeit $level';
  }

  @override
  String chapterN(String number) {
    return 'Kapitel $number';
  }

  @override
  String nLessons(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lektionen',
      one: '1 Lektion',
    );
    return '$_temp0';
  }

  @override
  String lessonsProgress(int done, int total) {
    return '$done / $total Lektionen';
  }

  @override
  String get multipleChoice => 'Multiple Choice';

  @override
  String get sentenceFillIn => 'Satz';

  @override
  String get sentenceFillInPrompt => 'Lücke ausfüllen';

  @override
  String get practice => 'Üben →';

  @override
  String get sessionComplete => 'Sitzung abgeschlossen!';

  @override
  String get retry => 'Nochmal';

  @override
  String get nextLesson => 'Nächste Lektion →';

  @override
  String get lessonStart => 'Starten';

  @override
  String get lessonStateStarted => 'Begonnen';

  @override
  String get lessonStateKnown => 'Bekannt';

  @override
  String get lessonStateUnknown => 'Unbekannt';

  @override
  String get lessonStateLocked => 'Gesperrt';

  @override
  String get markLessonAsCompleted => 'Als erledigt markieren';

  @override
  String get lessonMarkedCompleted => 'Erledigt';

  @override
  String get dailyTraining => 'Tägliches Training';

  @override
  String get writingPractice => 'Schreibübung';

  @override
  String get next => 'Weiter →';

  @override
  String get correct => 'Richtig';

  @override
  String get correctAnswer => 'Richtige Antwort';

  @override
  String get missed => 'Falsch';

  @override
  String get timeSpent => 'Benötigte Zeit';

  @override
  String get flashcardDefaultPrompt => 'Was bedeutet das?';

  @override
  String get flashcardJapaneseQuestion => 'Wie sagt man das auf Japanisch?';

  @override
  String get tapToReveal => 'Zum Aufdecken tippen';

  @override
  String get tapToHide => 'Zum Verbergen tippen';

  @override
  String get flashcardNotYet => '✗  Noch nicht';

  @override
  String get flashcardGotIt => '✓  Gewusst';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get navHome => 'Start';

  @override
  String get navVocabulary => 'Vokabeln';

  @override
  String get greetingMorning => 'Guten Morgen';

  @override
  String get greetingAfternoon => 'Guten Tag';

  @override
  String get greetingEvening => 'Guten Abend';

  @override
  String get greetingSubtitle => 'Lass uns Japanisch lernen';

  @override
  String get streakLabel => 'Tage in Folge';

  @override
  String get streakSubtitle => 'Weiter so!';

  @override
  String get todaysSession => 'Heutige Lerneinheit';

  @override
  String reviewsDueUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fällige Wiederholungen',
      one: 'fällige Wiederholung',
    );
    return '$_temp0';
  }

  @override
  String get startReviews => 'Wiederholungen starten';

  @override
  String get yourDecks => 'Deine Stapel';

  @override
  String get keepLearning => 'Weiterlernen';

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String nNewToday(int count) {
    return '$count neue heute';
  }

  @override
  String nDue(int count) {
    return '$count fällig';
  }

  @override
  String reviewNDue(int count) {
    return '$count fällige wiederholen';
  }

  @override
  String lessonOfTotal(int index, int total) {
    return 'Lektion $index von $total';
  }

  @override
  String get strokeOrderPlaceholder => '▶ Strichfolge-Animation';

  @override
  String get strokeOrder => 'Strichfolge';

  @override
  String get selectLevel => 'Niveau auswählen';

  @override
  String get onyomi => 'Onyomi';

  @override
  String get kunyomi => 'Kunyomi';

  @override
  String get noExampleWordsFound => 'Keine Beispielwörter gefunden';

  @override
  String get posNoun => 'Substantiv';

  @override
  String get posVerb => 'Verb';

  @override
  String get posAdverb => 'Adverb';

  @override
  String get posNaAdjective => 'Na-Adjektiv';

  @override
  String get posIAdjective => 'I-Adjektiv';

  @override
  String get posNoAdjective => 'No-Adjektiv';

  @override
  String get posExpression => 'Ausdruck';

  @override
  String get posConjunction => 'Konjunktion';

  @override
  String get posInterjection => 'Interjektion';

  @override
  String get posPronoun => 'Pronomen';

  @override
  String get posNumeral => 'Zahlwort';

  @override
  String get posPrefix => 'Präfix';

  @override
  String get posSuffix => 'Suffix';

  @override
  String get posParticle => 'Partikel';

  @override
  String get posCounter => 'Zählwort';

  @override
  String get posAuxiliaryVerb => 'Hilfsverb';

  @override
  String get posAuxiliary => 'Auxiliar';

  @override
  String get posCopula => 'Kopula';

  @override
  String get posAuxiliaryAdjective => 'Hilfsadjektiv';

  @override
  String get posPreNounAdj => 'Pränominales Adj.';

  @override
  String get posAdjIxClass => 'Adj. (ii/yoi)';

  @override
  String get posPrenominalAdj => 'Pränominales Adj.';

  @override
  String get posNounSuffix => 'Nominalsuffix';

  @override
  String get posNounPrefix => 'Nominalpräfix';

  @override
  String get posSuruSpecial => 'Suru-Verb (spez.)';

  @override
  String get posSuruIrregular => 'Suru-Verb (unreg.)';

  @override
  String get levelN5 => 'Anfänger';

  @override
  String get levelN4 => 'Grundstufe';

  @override
  String get levelN3 => 'Mittelstufe';

  @override
  String get levelN2 => 'Obere Mittelstufe';

  @override
  String get levelN1 => 'Fortgeschritten';

  @override
  String get vocabularyLevel1 => 'Am häufigsten';

  @override
  String get vocabularyLevel2 => 'Sehr häufig';

  @override
  String get vocabularyLevel3 => 'Häufig';

  @override
  String get vocabularyLevel4 => 'Selten';

  @override
  String get vocabularyLevel5 => 'Sehr selten';

  @override
  String get meaning => 'Bedeutung';

  @override
  String nMeanings(int count) {
    return '$count Bedeutungen';
  }

  @override
  String showNMoreMeanings(int count) {
    return '$count weitere anzeigen';
  }

  @override
  String get exampleSentences => 'Im Satz';

  @override
  String translationFallbackNotice(String language) {
    return 'Hierfür gibt es noch keine Übersetzung auf $language, daher wird Englisch angezeigt.';
  }

  @override
  String get meaningsInEnglish => 'Auf Englisch';

  @override
  String translationCoarseNotice(String language) {
    return '$language hat nur einen Eintrag für dieses Wort, daher werden auch die englischen Bedeutungen gezeigt.';
  }

  @override
  String get writtenWith => 'Geschrieben mit';

  @override
  String get youCanRead => 'Du kannst lesen';

  @override
  String get ofWrittenJapanese =>
      'von allem, was auf Japanisch geschrieben wird';

  @override
  String coverageAtLeast(int percent) {
    return 'mindestens $percent %';
  }

  @override
  String get finishThisLevel => 'Diese Stufe abschließen';

  @override
  String levelReaches(int count) {
    return 'lesbar, mit $count Wörtern';
  }

  @override
  String get vocabularyLevels => 'Stufen';

  @override
  String charactersSubtitle(int total) {
    return 'Kana · Kanji N5–N1 · $total Kana';
  }

  @override
  String get charactersSubtitleShort => 'Kana · Kanji N5–N1';

  @override
  String nKanji(int count) {
    return '$count Kanji';
  }

  @override
  String get kanaRowVowels => 'Vokale';

  @override
  String get settingsResetProgress => 'Alle Fortschritte zurücksetzen';

  @override
  String get resetProgressTitle => 'Alle Fortschritte zurücksetzen?';

  @override
  String get resetProgressBody =>
      'Alle SRS-Karten werden dauerhaft gelöscht, und die App beginnt wieder mit den Willkommensseiten.';

  @override
  String get resetKanaTitle => 'Dieses Kana zurücksetzen?';

  @override
  String get resetKanjiTitle => 'Dieses Kanji zurücksetzen?';

  @override
  String get resetKanaBody =>
      'SRS-Daten für dieses Zeichen werden dauerhaft gelöscht.';

  @override
  String get resetCharacterProgress =>
      'Fortschritt dieses Zeichens zurücksetzen';

  @override
  String get resetConfirm => 'Zurücksetzen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get settingsPractice => 'Übung';

  @override
  String get settingsExercises => 'Übungen';

  @override
  String get settingsStudyScopeNote => 'Gilt für jede bewertete Sitzung.';

  @override
  String get settingsHomeScreen => 'Startbildschirm';

  @override
  String get settingsHomeScreenHint =>
      'Schalten Sie einen Bereich aus, um ihn auf der Startseite auszublenden und seine täglichen Wiederholungen zu stoppen.';

  @override
  String get settingsApp => 'App';

  @override
  String get settingsHomeAll => 'Alle Bereiche';

  @override
  String get settingsHomeNone => 'Keine';

  @override
  String get settingsPracticeNewCharacters => 'Neue Zeichen pro Tag';

  @override
  String get settingsPracticeNewVocabulary => 'Neues Vokabular pro Tag';

  @override
  String get settingsAppearance => 'Erscheinungsbild';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsSendFeedback => 'Feedback senden';

  @override
  String get feedbackEmailSubject => 'Manabi Do Feedback';

  @override
  String get feedbackEmailBodyHint =>
      'Was gut funktioniert, was nicht, und was fehlt.';

  @override
  String feedbackNoMailApp(String email) {
    return 'Keine E-Mail-App gefunden. Adresse: $email';
  }

  @override
  String get feedbackAddressCopied => 'Adresse kopiert';

  @override
  String get settingsSupportDeveloper => 'Entwicklung unterstützen';

  @override
  String supportNoBrowser(String url) {
    return 'Link konnte nicht geöffnet werden. $url';
  }

  @override
  String get supportLinkCopied => 'Link kopiert';

  @override
  String get aboutTitle => 'Über';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDataSources => 'Datenquellen';

  @override
  String get aboutDataSourcesIntro =>
      'Die Wörter, Kanji, Sätze und Häufigkeitsdaten der App stammen alle aus externen Quellen. Jede wird hier mit der von ihr verlangten Lizenz genannt.';

  @override
  String get aboutEdrdgNotice =>
      'Diese App verwendet JMdict und KANJIDIC2, veröffentlicht von der Electronic Dictionary Research and Development Group (EDRDG) unter einer Creative Commons Attribution-ShareAlike 4.0 International Lizenz.';

  @override
  String get aboutEdrdgLink => 'edrdg.org';

  @override
  String get aboutKanjiVgNotice =>
      'Die Strichreihenfolge-Diagramme verwenden KanjiVG von Ulrich Apel, lizenziert unter Creative Commons Attribution-ShareAlike 3.0 Unported.';

  @override
  String get aboutKanjiVgLink => 'kanjivg.tagaini.net';

  @override
  String get aboutTatoebaNotice =>
      'Beispielsätze stammen von Tatoeba (tatoeba.org), einem gemeinschaftlich erstellten mehrsprachigen Korpus, lizenziert unter Creative Commons Attribution 2.0.';

  @override
  String get aboutTatoebaLink => 'tatoeba.org';

  @override
  String get aboutWallerNotice =>
      'Die Schwierigkeitsstufen der Kanji stammen aus davidluzgouveia/kanji-data, das auf den von Jonathan Waller zusammengestellten JLPT-Wortschatz- und Kanji-Listen aufbaut, lizenziert unter Creative Commons Attribution. Seine Wortschatzlisten bestimmten in Versionen vor 24 auch die Wortstufen.';

  @override
  String get aboutWallerLink => 'tanos.co.uk';

  @override
  String get aboutJanomeNotice =>
      'Beispielsätze werden mit Janome ausgewählt, einem morphologischen Analysewerkzeug für Japanisch, lizenziert unter der Apache-Lizenz 2.0. Es bestimmt, welche Wörter ein Satz wirklich enthält.';

  @override
  String get aboutJanomeLink => 'mocobeta.github.io/janome';

  @override
  String get aboutBccwjNotice =>
      'Die Wortschwierigkeit, die Vokabelstufen und der Anteil des geschriebenen Japanisch, den jede Lerngruppe abdeckt, werden aus der Worthäufigkeit im Balanced Corpus of Contemporary Written Japanese berechnet, veröffentlicht vom National Institute for Japanese Language and Linguistics (NINJAL).';

  @override
  String get aboutBccwjLink => 'clrd.ninjal.ac.jp';

  @override
  String get aboutOpenSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String get practiceSessionDone => 'Sitzung abgeschlossen';

  @override
  String practiceReviewed(int count) {
    return '$count wiederholt';
  }

  @override
  String practiceGotIt(int count) {
    return '$count gewusst';
  }

  @override
  String practiceNotYet(int count) {
    return '$count noch nicht';
  }

  @override
  String get practiceEmpty => 'Nichts zu wiederholen · komm morgen wieder!';

  @override
  String get practiceDone => 'Fertig';

  @override
  String get quitPracticeTitle => 'Sitzung verlassen?';

  @override
  String get quitPracticeBody =>
      'Die verbleibenden Elemente werden nicht geübt.';

  @override
  String get quit => 'Verlassen';

  @override
  String get drawingPractice => 'Schreiben üben';

  @override
  String get selfAssessQuestion => 'Hast du es gewusst?';

  @override
  String get ratingAgain => 'Nochmal';

  @override
  String get ratingHard => 'Schwer';

  @override
  String get ratingGood => 'Gut';

  @override
  String get ratingEasy => 'Leicht';

  @override
  String get drawingReference => 'Referenz';

  @override
  String get drawingYourAnswer => 'Deine Antwort';

  @override
  String get drawingCheck => 'Prüfen';

  @override
  String get drawingUndo => 'Rückgängig';

  @override
  String get drawingClear => 'Löschen';

  @override
  String get drawingHint => 'Hinweis';

  @override
  String drawingStrokeCount(int count) {
    return '$count Striche';
  }

  @override
  String drawingMistakeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehler',
      one: '1 Fehler',
      zero: 'Perfekt!',
    );
    return '$_temp0';
  }

  @override
  String get mcqSelectKanaReading => 'Wie lautet die Lesung dieses Kana?';

  @override
  String get mcqSelectMeaning => 'Was bedeutet dieses Kanji?';

  @override
  String get mcqSelectWordMeaning => 'Was bedeutet dieses Wort?';

  @override
  String mcqSelectKanji(String meaning) {
    return 'Welches Kanji steht für: \"$meaning\"?';
  }

  @override
  String get srsStateNew => 'Neu';

  @override
  String get srsStateLearning => 'In Bearbeitung';

  @override
  String get srsStateApprentice => 'Anfänger';

  @override
  String get srsStateFamiliar => 'Vertraut';

  @override
  String get srsStateMastered => 'Gelernt';

  @override
  String get srsStateExpert => 'Experte';

  @override
  String get srsDueToday => 'Heute fällig';

  @override
  String srsDueIn(int days) {
    return 'In $days T.';
  }

  @override
  String get openWord => 'Öffnen';

  @override
  String nWords(int count) {
    return '$count Wörter';
  }

  @override
  String vocabularySubtitle(int total) {
    return '$total Wörter entdecken';
  }

  @override
  String get vocabularySubtitleShort => 'Wörter entdecken';

  @override
  String nNew(int count) {
    return '$count neu';
  }

  @override
  String get reviewsDueSubtitle => 'Tippen um die Sitzung zu starten';

  @override
  String get reviewNow => 'Jetzt üben';

  @override
  String get studyNow => 'Jetzt lernen';

  @override
  String get reviewAndStudy => 'Üben & lernen';

  @override
  String get viewDetail => 'Details anzeigen';

  @override
  String get sessionReview => 'Sitzungsübersicht';

  @override
  String get reviewClozePrompt => 'Wähle das passende Wort für den Satz';

  @override
  String get sessionReviewEmpty => 'Du hast noch nichts beantwortet.';

  @override
  String sessionReviewCount(int answered, int total) {
    return '$answered von $total';
  }

  @override
  String get sessionReviewYourAnswer => 'Deine Antwort';

  @override
  String get sessionReviewCorrectAnswer => 'Richtige Antwort';

  @override
  String get sessionReviewChangeGrade => 'Bewertung ändern';

  @override
  String sessionReviewShowAll(int count) {
    return 'Alle $count Bedeutungen anzeigen';
  }

  @override
  String get sessionReviewShowLess => 'Weniger anzeigen';

  @override
  String get ratingIncorrect => 'Falsch';

  @override
  String get ratingCorrect => 'Richtig';

  @override
  String get reviewKindKanjiWriting => 'Kanji · Schreiben';

  @override
  String get reviewKindVocabularySentence => 'Wortschatz · Satz';

  @override
  String reviewDrawPrompt(String meaning) {
    return 'Zeichne das Kanji für: $meaning';
  }

  @override
  String get allCaughtUp => 'Alles erledigt!';

  @override
  String get allCaughtUpSubtitle =>
      'Komm später für weitere Wiederholungen zurück';

  @override
  String get grammarChapters => 'Themen';

  @override
  String get japaneseBasics => 'Japanische Grundlagen';

  @override
  String get japaneseBasicsSubtitle => 'Sprachliche Grundlagen';

  @override
  String get grammarSubtitle => 'Grundlagen & JLPT N5–N1';

  @override
  String get searchKanji => 'Kanji suchen';

  @override
  String get searchKanjiHint => 'Kanji, Lesung oder Bedeutung…';

  @override
  String get searchKanjiPrompt => 'Nach Kanji, Lesung oder Bedeutung suchen';

  @override
  String get searchVocabulary => 'Wortschatz suchen';

  @override
  String get searchVocabularyHint => 'Wort, Lesung oder Bedeutung…';

  @override
  String get noResults => 'Keine Ergebnisse';

  @override
  String groupN(int n) {
    return 'Gruppe $n';
  }

  @override
  String get practiceSettingsTitle => 'Übungseinstellungen';

  @override
  String get practiceSettingsRecognition => 'Erkennung';

  @override
  String get recognitionStrict => 'Streng';

  @override
  String get recognitionNormal => 'Normal';

  @override
  String get recognitionLenient => 'Großzügig';

  @override
  String get practiceSettingsSessionLength => 'Länge beim freien Üben';

  @override
  String get practiceSettingsMcqChoices => 'Optionen pro Frage';

  @override
  String get sessionLengthHint => 'Gilt ab der nächsten Sitzung';

  @override
  String get practiceSettingsHint => 'Hinweis';

  @override
  String get hintMeaning => 'Bedeutung';

  @override
  String get hintReadings => 'Lesungen';

  @override
  String get hintBoth => 'Beides';

  @override
  String get ghostKanjiLabel => 'Geist-Kanji';

  @override
  String get ghostKanjiSubtitle => 'Kanji-Umriss beim Zeichnen anzeigen';

  @override
  String get snapToReferenceLabel => 'An Referenz einrasten';

  @override
  String get snapToReferenceSubtitle =>
      'Korrekte Striche durch saubere Referenz ersetzen';

  @override
  String get showStrokeCountLabel => 'Strichanzahl anzeigen';

  @override
  String get showStrokeCountSubtitle =>
      'Anzahl der Striche als Hinweis anzeigen';

  @override
  String get autoAdvanceLabel => 'Auto-Weiter';

  @override
  String get autoAdvanceSubtitle =>
      'Automatisch weitergehen und jede Antwort für dich bewerten';

  @override
  String get hintUsedFeedback => 'Hinweis benutzt · als falsch markiert';

  @override
  String get flashcardPractice => 'Karteikarten';

  @override
  String get mcqPractice => 'Multiple Choice';

  @override
  String get freePractice => 'Freies Üben';

  @override
  String get sentencePractice => 'Sätze';

  @override
  String get sentenceSettingsLabel => 'Satzübung';

  @override
  String get showMcqFuriganaLabel => 'Furigana in der Aufgabe';

  @override
  String get showMcqFuriganaSubtitle =>
      'Lesung über Kanji im japanischen Wort anzeigen';

  @override
  String get showSentenceFuriganaLabel => 'Furigana im Satz';

  @override
  String get showSentenceFuriganaSubtitle =>
      'Lesung über Kanji im Satz anzeigen';

  @override
  String get showChoiceFuriganaLabel => 'Furigana in Antworten';

  @override
  String get showChoiceFuriganaSubtitle =>
      'Lesung in den Antwortoptionen anzeigen';

  @override
  String get translationModeLabel => 'Übersetzung';

  @override
  String get translationModeAlways => 'Immer';

  @override
  String get translationModeOnDemand => 'Schaltfläche';

  @override
  String get translationModeNever => 'Nie';

  @override
  String get nativeTranslationOnlyLabel => 'Nur meine Sprache';

  @override
  String get nativeTranslationOnlySubtitle =>
      'Sätze ohne Übersetzung in Ihrer Sprache überspringen';

  @override
  String get japanese => 'Japanisch';

  @override
  String get copyJapanese => 'Japanisch kopieren';

  @override
  String get copyTranslation => 'Übersetzung kopieren';

  @override
  String get copiedToClipboard => 'Kopiert';

  @override
  String get kanjiInSentence => 'Kanji in diesem Satz';

  @override
  String get wordsInSentence => 'Wörter in diesem Satz';

  @override
  String writtenAs(String form) {
    return 'hier $form';
  }

  @override
  String get viewSentence => 'Satz ansehen';

  @override
  String get copy => 'Kopieren';

  @override
  String get hide => 'Ausblenden';

  @override
  String get grammarPractice => 'Üben';

  @override
  String get grammarMcqPrompt => 'Was bedeutet dieser Satz?';

  @override
  String get grammarBuilderPrompt => 'Ordne den Satz';

  @override
  String get grammarErrorDetectionPrompt => 'Welcher Satz ist korrekt?';

  @override
  String get example => 'Beispiel';

  @override
  String get showExampleLabel => 'Beispiel anzeigen';

  @override
  String get showExampleSubtitle =>
      'Einen Beispielsatz auf Vokabel- und Grammatikkarten anzeigen';

  @override
  String get speakPronunciation => 'Aussprache abspielen';

  @override
  String get settingsDetailedGrading => 'Detaillierte Bewertung';

  @override
  String get settingsDetailedGradingSubtitle =>
      'Mit Nochmal / Schwer / Gut / Leicht bewerten statt nur Noch nicht / Gewusst';

  @override
  String get replayStrokeOrder => 'Strichfolge erneut abspielen';

  @override
  String increaseSetting(String label) {
    return '$label erhöhen';
  }

  @override
  String decreaseSetting(String label) {
    return '$label verringern';
  }

  @override
  String get deckCaughtUp => 'Erledigt';

  @override
  String get deckNotStarted => 'Starten';

  @override
  String get deckContinue => 'Weiter';

  @override
  String get onboardingWelcome => 'Willkommen';

  @override
  String get onboardingLanguageBody =>
      'Wählen Sie die Sprache für Bedeutungen und Lektionen. Sie können sie später in den Einstellungen ändern.';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingHookTitle => '750 Wörter sind die Hälfte';

  @override
  String get onboardingHookBody =>
      'Wörter werden in der Reihenfolge gelehrt, in der sie tatsächlich geschrieben werden, gemessen an 18 Millionen Wörtern Japanisch. Die erste Stufe allein deckt die Hälfte von allem Geschriebenen ab.';

  @override
  String onboardingLevelWords(int level, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Stufe $level · $countString Wörter';
  }

  @override
  String get onboardingStudyTitle => 'Was möchten Sie lernen?';

  @override
  String get onboardingStudyBody =>
      'Schalten Sie ein, was auf Ihrem Startbildschirm erscheinen soll. Nichts ist festgelegt — den Rest können Sie jederzeit hinzufügen.';

  @override
  String get onboardingPaceTitle => 'Wie viel pro Tag?';

  @override
  String get onboardingPaceBody =>
      'Neue Einträge pro Tag. Wiederholungen kommen dazu und pendeln sich nach ein paar Tagen ein.';

  @override
  String onboardingPaceEstimate(int minutes) {
    return 'Etwa $minutes Minuten pro Tag';
  }

  @override
  String get onboardingStart => 'Loslegen';

  @override
  String get onboardingSkip => 'Später einrichten';

  @override
  String get onboardingPickOne => 'Wählen Sie mindestens eines aus.';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes Min. $seconds s';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String intervalMinutes(int n) {
    return '$n Min.';
  }

  @override
  String intervalHours(int n) {
    return '$n Std.';
  }

  @override
  String intervalDays(int n) {
    return '$n T.';
  }

  @override
  String intervalMonths(int n) {
    return '$n Mon.';
  }

  @override
  String get loadError =>
      'Konnte nicht geladen werden. Versuche es später erneut.';

  @override
  String widgetNextReview(String time) {
    return 'Nächste um $time';
  }

  @override
  String get widgetKanjiOfTheDay => 'Kanji des Tages';

  @override
  String get widgetResume => 'Fortsetzen';

  @override
  String get widgetAllLessonsRead => 'Alle Lektionen gelesen';

  @override
  String get widgetActivityRange => 'Letzte 20 Wochen';

  @override
  String get widgetLess => 'Weniger';

  @override
  String get widgetMore => 'Mehr';

  @override
  String get reminderChannelName => 'Lernerinnerungen';

  @override
  String get reminderChannelDescription =>
      'Eine tägliche Erinnerung, wenn Wiederholungen warten';

  @override
  String reminderDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fällige Wiederholungen',
      one: '$count fällige Wiederholung',
    );
    return '$_temp0';
  }

  @override
  String get reminderDueBody =>
      'Ein paar Minuten genügen, um sie frisch zu halten';

  @override
  String reminderStreakBody(int days) {
    return 'Halten Sie Ihre Serie von $days Tagen am Laufen';
  }

  @override
  String reminderStreakTitle(int days) {
    return 'Verlieren Sie nicht Ihre Serie von $days Tagen';
  }

  @override
  String get reminderStreakOnlyBody =>
      'Eine kurze Einheit heute hält sie am Leben';

  @override
  String get settingsReminders => 'Erinnerungen';

  @override
  String get settingsDailyReminder => 'Tägliche Erinnerung';

  @override
  String get settingsReminderTime => 'Uhrzeit';

  @override
  String get settingsRemindersNote =>
      'Nur wenn Wiederholungen fällig sind oder Ihre Serie in Gefahr ist.';

  @override
  String get remindersBlocked =>
      'Benachrichtigungen sind für Manabi Do ausgeschaltet.';

  @override
  String get remindersOpenSystemSettings => 'Einstellungen öffnen';

  @override
  String get onboardingRemindersTitle => 'Eine tägliche Erinnerung?';

  @override
  String get onboardingRemindersBody =>
      'Eine Benachrichtigung am Tag, nur wenn Wiederholungen warten oder Ihre Serie in Gefahr ist. Jederzeit in den Einstellungen änderbar.';

  @override
  String get onboardingRemindMe => 'Erinnern Sie mich';

  @override
  String get onboardingNotNow => 'Nicht jetzt';

  @override
  String onboardingReminderAt(String time) {
    return 'Jeden Tag um $time';
  }

  @override
  String get settingsColourTheme => 'Farbthema';

  @override
  String get summarySessionComplete => 'Sitzung beendet';

  @override
  String get summaryPracticeComplete => 'Übung beendet';

  @override
  String summaryReviewedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Karten wiederholt',
      one: '1 Karte wiederholt',
    );
    return '$_temp0';
  }

  @override
  String get summaryAllDoneTitle => 'Die heutigen Wiederholungen sind erledigt';

  @override
  String summaryPracticeTitle(int got, int total) {
    return '$got von $total richtig';
  }

  @override
  String summaryMetaMixed(String time, int remembered, int again) {
    return '$time · $remembered gewusst, $again noch einmal ansehen';
  }

  @override
  String summaryMetaPerfect(String time) {
    return '$time · alles gewusst';
  }

  @override
  String get practiceModeTitle => 'Übungsmodus: wird nicht gespeichert';

  @override
  String get practiceModeBody =>
      'Üben Sie so viel Sie möchten. Ihr Wiederholungsplan ändert sich nur mit den heutigen Wiederholungen auf der Startseite.';

  @override
  String get practiceModeGoToReviews => 'Zu den heutigen Wiederholungen';

  @override
  String get summaryFreePracticeNote =>
      'Freies Üben. Nichts hiervon ändert Ihren Wiederholungsplan.';

  @override
  String summaryStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage in Folge',
      one: '1 Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String summaryStreakToday(int days) {
    return 'Heute zählt. Kommen Sie morgen wieder, dann sind es $days.';
  }

  @override
  String get summaryHowItWent => 'So lief es';

  @override
  String get summaryLookAgain => 'Noch einmal ansehen';

  @override
  String summaryAllAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Antworten',
      one: 'Antwort ansehen',
    );
    return '$_temp0';
  }

  @override
  String get summaryYouChose => 'Ihre Wahl';

  @override
  String get summaryHardNote => 'Richtig, aber mit Zögern';

  @override
  String get summaryComingBack => 'Kommt wieder';

  @override
  String get summaryLaterToday => 'später heute';

  @override
  String get summaryTomorrow => 'morgen';

  @override
  String get summaryLater => 'später';

  @override
  String summaryNextAt(String time) {
    return 'nächste um $time';
  }

  @override
  String summaryNextTomorrow(String time) {
    return 'nächste morgen um $time';
  }

  @override
  String summaryNextOn(String time) {
    return 'nächste am $time';
  }

  @override
  String summaryStillDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heute sind noch $count Wiederholungen fällig',
      one: 'Heute ist noch 1 Wiederholung fällig',
    );
    return '$_temp0';
  }

  @override
  String get summaryContinue => 'Wiederholungen fortsetzen';

  @override
  String summaryPracticeMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Die $count noch einmal üben',
      one: 'Noch einmal üben',
    );
    return '$_temp0';
  }

  @override
  String summaryPracticeAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count noch einmal',
      one: 'Noch einmal üben',
    );
    return '$_temp0';
  }

  @override
  String get summaryDone => 'Fertig';

  @override
  String get summaryDoneForToday => 'Fertig für heute';

  @override
  String summaryRoomForMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch Lust? $count neue Einträge sind bereit.',
      one: 'Noch Lust? 1 neuer Eintrag ist bereit.',
    );
    return '$_temp0';
  }

  @override
  String summaryLearnNew(int count) {
    return '$count neue lernen';
  }

  @override
  String get summaryGotIt => 'Gewusst';

  @override
  String get summaryNotYet => 'Noch nicht';
}
