// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Manabi Do';

  @override
  String get tagline => 'Apprends le japonais · hors ligne, à ton rythme';

  @override
  String get signInWithGoogle => 'Connecte-toi avec Google';

  @override
  String get signInWithApple => 'Connecte-toi avec Apple';

  @override
  String get continueAsGuest => 'Continuer sans compte →';

  @override
  String get or => 'ou';

  @override
  String get sectionGrammar => 'Grammaire';

  @override
  String get sectionCharacters => 'Caractères';

  @override
  String get sectionVocabulary => 'Vocabulaire';

  @override
  String get tabHiragana => 'Hiragana';

  @override
  String get tabKatakana => 'Katakana';

  @override
  String get tabKanji => 'Kanji';

  @override
  String get kana => 'Kana';

  @override
  String get skipKana => 'Passer (ignorer pour les révisions)';

  @override
  String get skippedKana => 'Ignoré';

  @override
  String get statusNotStarted => 'Pas encore commencé';

  @override
  String get chapterLocked => 'Chapitre verrouillé';

  @override
  String get chapterLockedBody =>
      'Terminez le chapitre précédent pour débloquer celui-ci, ou continuez quand même.';

  @override
  String get groupLocked => 'Groupe verrouillé';

  @override
  String get groupLockedBody =>
      'Terminez le groupe précédent pour débloquer celui-ci, ou continuez quand même.';

  @override
  String get lessonLocked => 'Leçon verrouillée';

  @override
  String get lessonLockedBody =>
      'Terminez la leçon précédente pour débloquer celle-ci, ou continuez quand même.';

  @override
  String get chapterUnlockAnyway => 'Débloquer quand même';

  @override
  String get exampleWords => 'Exemples';

  @override
  String get readings => 'Lectures';

  @override
  String difficultyLevel(int level) {
    return 'Difficulté $level';
  }

  @override
  String chapterN(String number) {
    return 'Chapitre $number';
  }

  @override
  String nLessons(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leçons',
      one: '1 leçon',
    );
    return '$_temp0';
  }

  @override
  String lessonsProgress(int done, int total) {
    return '$done / $total leçons';
  }

  @override
  String get multipleChoice => 'Choix multiple';

  @override
  String get sentenceFillIn => 'Phrase';

  @override
  String get sentenceFillInPrompt => 'Complétez la phrase';

  @override
  String get practice => 'S\'entraîner →';

  @override
  String get sessionComplete => 'Séance terminée !';

  @override
  String get retry => 'Réessayer';

  @override
  String get nextLesson => 'Leçon suivante →';

  @override
  String get lessonStart => 'Commencer';

  @override
  String get lessonStateStarted => 'En cours';

  @override
  String get lessonStateKnown => 'Connu';

  @override
  String get lessonStateUnknown => 'Inconnu';

  @override
  String get lessonStateLocked => 'Verrouillé';

  @override
  String get markLessonAsCompleted => 'Marquer comme terminé';

  @override
  String get lessonMarkedCompleted => 'Terminé';

  @override
  String get dailyTraining => 'Entraînement quotidien';

  @override
  String get writingPractice => 'Pratique de l\'écriture';

  @override
  String get next => 'Suivant →';

  @override
  String get correct => 'Correct';

  @override
  String get correctAnswer => 'Réponse correcte';

  @override
  String get missed => 'Raté';

  @override
  String get timeSpent => 'Temps passé';

  @override
  String get flashcardDefaultPrompt => 'C\'est quoi ?';

  @override
  String get flashcardJapaneseQuestion => 'Comment dit-on ça en japonais ?';

  @override
  String get tapToReveal => 'Appuie pour révéler';

  @override
  String get tapToHide => 'Appuie pour masquer';

  @override
  String get flashcardNotYet => '✗  Pas encore';

  @override
  String get flashcardGotIt => '✓  Je sais';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get navHome => 'Accueil';

  @override
  String get navVocabulary => 'Vocab';

  @override
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bon après-midi';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String get greetingSubtitle => 'Un peu de japonais ?';

  @override
  String get streakLabel => 'jours de suite';

  @override
  String get streakSubtitle => 'Continue comme ça !';

  @override
  String get todaysSession => 'Session du jour';

  @override
  String reviewsDueUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'révisions à faire',
      one: 'révision à faire',
    );
    return '$_temp0';
  }

  @override
  String get startReviews => 'Commencer les révisions';

  @override
  String get yourDecks => 'Vos paquets';

  @override
  String get keepLearning => 'Continuer à apprendre';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String nNewToday(int count) {
    return '$count nouveaux aujourd\'hui';
  }

  @override
  String nDue(int count) {
    return '$count à réviser';
  }

  @override
  String reviewNDue(int count) {
    return 'Réviser $count en retard';
  }

  @override
  String lessonOfTotal(int index, int total) {
    return 'Leçon $index sur $total';
  }

  @override
  String get strokeOrderPlaceholder => '▶ Animation de l\'ordre des traits';

  @override
  String get strokeOrder => 'Ordre des traits';

  @override
  String get selectLevel => 'Choisir un niveau';

  @override
  String get onyomi => 'onyomi';

  @override
  String get kunyomi => 'kunyomi';

  @override
  String get noExampleWordsFound => 'Aucun exemple trouvé';

  @override
  String get posNoun => 'Nom';

  @override
  String get posVerb => 'Verbe';

  @override
  String get posAdverb => 'Adverbe';

  @override
  String get posNaAdjective => 'Adjectif na';

  @override
  String get posIAdjective => 'Adjectif i';

  @override
  String get posNoAdjective => 'Adjectif no';

  @override
  String get posExpression => 'Expression';

  @override
  String get posConjunction => 'Conjonction';

  @override
  String get posInterjection => 'Interjection';

  @override
  String get posPronoun => 'Pronom';

  @override
  String get posNumeral => 'Numéral';

  @override
  String get posPrefix => 'Préfixe';

  @override
  String get posSuffix => 'Suffixe';

  @override
  String get posParticle => 'Particule';

  @override
  String get posCounter => 'Compteur';

  @override
  String get posAuxiliaryVerb => 'Verbe aux.';

  @override
  String get posAuxiliary => 'Auxiliaire';

  @override
  String get posCopula => 'Copule';

  @override
  String get posAuxiliaryAdjective => 'Adj. auxiliaire';

  @override
  String get posPreNounAdj => 'Adj. pré-nominal';

  @override
  String get posAdjIxClass => 'Adj. (ii/yoi)';

  @override
  String get posPrenominalAdj => 'Adj. prénominal';

  @override
  String get posNounSuffix => 'Suffixe nominal';

  @override
  String get posNounPrefix => 'Préfixe nominal';

  @override
  String get posSuruSpecial => 'Verbe suru (spécial)';

  @override
  String get posSuruIrregular => 'Verbe suru (irrég.)';

  @override
  String get levelN5 => 'Débutant';

  @override
  String get levelN4 => 'Élémentaire';

  @override
  String get levelN3 => 'Intermédiaire';

  @override
  String get levelN2 => 'Intermédiaire supérieur';

  @override
  String get levelN1 => 'Avancé';

  @override
  String get vocabularyLevel1 => 'Les plus courants';

  @override
  String get vocabularyLevel2 => 'Très courants';

  @override
  String get vocabularyLevel3 => 'Courants';

  @override
  String get vocabularyLevel4 => 'Peu courants';

  @override
  String get vocabularyLevel5 => 'Rares';

  @override
  String get meaning => 'Sens';

  @override
  String nMeanings(int count) {
    return '$count sens';
  }

  @override
  String showNMoreMeanings(int count) {
    return 'Afficher $count de plus';
  }

  @override
  String get exampleSentences => 'Dans une phrase';

  @override
  String translationFallbackNotice(String language) {
    return 'Pas encore de traduction en $language pour ceci : l\'anglais est affiché.';
  }

  @override
  String get meaningsInEnglish => 'En anglais';

  @override
  String translationCoarseNotice(String language) {
    return 'Le $language n\'a qu\'une entrée pour ce mot : les sens anglais sont aussi affichés.';
  }

  @override
  String get writtenWith => 'Écrit avec';

  @override
  String get youCanRead => 'Vous pouvez lire';

  @override
  String get ofWrittenJapanese => 'de tout ce qui s\'écrit en japonais';

  @override
  String coverageAtLeast(int percent) {
    return 'au moins $percent %';
  }

  @override
  String get finishThisLevel => 'Terminer ce niveau';

  @override
  String levelReaches(int count) {
    return 'lisible, avec $count mots';
  }

  @override
  String get vocabularyLevels => 'Niveaux';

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
  String get kanaRowVowels => 'Voyelles';

  @override
  String get settingsResetProgress => 'Réinitialiser la progression';

  @override
  String get resetProgressTitle => 'Réinitialiser toute la progression ?';

  @override
  String get resetProgressBody =>
      'Toutes les cartes SRS seront définitivement supprimées, et l\'application reprendra depuis les écrans d\'accueil.';

  @override
  String get resetKanaTitle => 'Réinitialiser ce kana ?';

  @override
  String get resetKanjiTitle => 'Réinitialiser ce kanji ?';

  @override
  String get resetKanaBody =>
      'Les données SRS de ce caractère seront définitivement supprimées.';

  @override
  String get resetCharacterProgress =>
      'Réinitialiser la progression de ce caractère';

  @override
  String get resetConfirm => 'Réinitialiser';

  @override
  String get cancel => 'Annuler';

  @override
  String get settingsPractice => 'Entraînement';

  @override
  String get settingsExercises => 'Exercices';

  @override
  String get settingsStudyScopeNote => 'S\'applique à chaque session notée.';

  @override
  String get settingsHomeScreen => 'Écran d\'accueil';

  @override
  String get settingsHomeScreenHint =>
      'Désactivez une section pour la masquer de l\'accueil et arrêter ses révisions quotidiennes.';

  @override
  String get settingsApp => 'Application';

  @override
  String get settingsHomeAll => 'Toutes les sections';

  @override
  String get settingsHomeNone => 'Aucune';

  @override
  String get settingsPracticeNewCharacters => 'Nouveaux caractères par jour';

  @override
  String get settingsPracticeNewVocabulary => 'Nouveau vocabulaire par jour';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsSendFeedback => 'Envoyer un commentaire';

  @override
  String get feedbackEmailSubject => 'Commentaire Manabi Do';

  @override
  String get feedbackEmailBodyHint =>
      'Ce qui fonctionne, ce qui ne va pas, ce qui manque.';

  @override
  String feedbackNoMailApp(String email) {
    return 'Aucune application de messagerie trouvée. Adresse : $email';
  }

  @override
  String get feedbackAddressCopied => 'Adresse copiée';

  @override
  String get settingsSupportDeveloper => 'Soutenir le développement';

  @override
  String supportNoBrowser(String url) {
    return 'Impossible d\'ouvrir le lien. $url';
  }

  @override
  String get supportLinkCopied => 'Lien copié';

  @override
  String get aboutTitle => 'À propos';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDataSources => 'Sources de données';

  @override
  String get aboutDataSourcesIntro =>
      'Les mots, kanji, phrases et données de fréquence de l\'application proviennent tous de sources externes. Chacune est nommée ici avec la licence qu\'elle exige.';

  @override
  String get aboutEdrdgNotice =>
      'Cette application utilise JMdict et KANJIDIC2, publiés par l\'Electronic Dictionary Research and Development Group (EDRDG) sous licence Creative Commons Attribution-ShareAlike 4.0 International.';

  @override
  String get aboutEdrdgLink => 'edrdg.org';

  @override
  String get aboutKanjiVgNotice =>
      'Les diagrammes d\'ordre des traits utilisent KanjiVG d\'Ulrich Apel, sous licence Creative Commons Attribution-ShareAlike 3.0 non transposé.';

  @override
  String get aboutKanjiVgLink => 'kanjivg.tagaini.net';

  @override
  String get aboutTatoebaNotice =>
      'Les exemples de phrases proviennent de Tatoeba (tatoeba.org), un corpus multilingue communautaire, sous licence Creative Commons Attribution 2.0.';

  @override
  String get aboutTatoebaLink => 'tatoeba.org';

  @override
  String get aboutWallerNotice =>
      'Les niveaux de difficulté des kanji proviennent de davidluzgouveia/kanji-data, construit sur les listes de vocabulaire et de kanji JLPT compilées par Jonathan Waller, sous licence Creative Commons Attribution. Ses listes de vocabulaire définissaient aussi les niveaux des mots dans les versions antérieures à 24.';

  @override
  String get aboutWallerLink => 'tanos.co.uk';

  @override
  String get aboutJanomeNotice =>
      'Les phrases d\'exemple sont choisies avec Janome, un analyseur morphologique japonais, sous licence Apache 2.0. Il détermine quels mots une phrase contient réellement.';

  @override
  String get aboutJanomeLink => 'mocobeta.github.io/janome';

  @override
  String get aboutBccwjNotice =>
      'La difficulté des mots, les niveaux de vocabulaire et la part du japonais écrit couverte par chaque groupe sont calculés à partir de la fréquence des mots dans le Balanced Corpus of Contemporary Written Japanese, publié par le National Institute for Japanese Language and Linguistics (NINJAL).';

  @override
  String get aboutBccwjLink => 'clrd.ninjal.ac.jp';

  @override
  String get aboutOpenSourceLicenses => 'Licences open source';

  @override
  String get practiceSessionDone => 'Session terminée !';

  @override
  String practiceReviewed(int count) {
    return '$count révisées';
  }

  @override
  String practiceGotIt(int count) {
    return '$count réussies';
  }

  @override
  String practiceNotYet(int count) {
    return '$count à revoir';
  }

  @override
  String get practiceEmpty => 'Rien à revoir · reviens demain !';

  @override
  String get practiceDone => 'Terminer';

  @override
  String get quitPracticeTitle => 'Quitter la session ?';

  @override
  String get quitPracticeBody => 'Les éléments restants ne seront pas révisés.';

  @override
  String get quit => 'Quitter';

  @override
  String get drawingPractice => 'S\'entraîner à tracer';

  @override
  String get selfAssessQuestion => 'Tu l\'as eu ?';

  @override
  String get ratingAgain => 'Raté';

  @override
  String get ratingHard => 'Dur';

  @override
  String get ratingGood => 'Bien';

  @override
  String get ratingEasy => 'Facile';

  @override
  String get drawingReference => 'Référence';

  @override
  String get drawingYourAnswer => 'Ta réponse';

  @override
  String get drawingCheck => 'Vérifier';

  @override
  String get drawingUndo => 'Annuler';

  @override
  String get drawingClear => 'Effacer';

  @override
  String get drawingHint => 'Indice';

  @override
  String drawingStrokeCount(int count) {
    return '$count traits';
  }

  @override
  String drawingMistakeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs',
      one: '1 erreur',
      zero: 'Parfait !',
    );
    return '$_temp0';
  }

  @override
  String get mcqSelectKanaReading => 'Quelle est la lecture de ce kana ?';

  @override
  String get mcqSelectMeaning => 'Ce kanji veut dire ?';

  @override
  String get mcqSelectWordMeaning => 'Que signifie ce mot ?';

  @override
  String mcqSelectKanji(String meaning) {
    return 'Quel kanji pour \"$meaning\" ?';
  }

  @override
  String get srsStateNew => 'Nouveau';

  @override
  String get srsStateLearning => 'En cours';

  @override
  String get srsStateApprentice => 'Apprenti';

  @override
  String get srsStateFamiliar => 'Familier';

  @override
  String get srsStateMastered => 'Maîtrisé';

  @override
  String get srsStateExpert => 'Expert';

  @override
  String get srsDueToday => 'À revoir aujourd\'hui';

  @override
  String srsDueIn(int days) {
    return 'Dans ${days}j';
  }

  @override
  String get openWord => 'Ouvrir';

  @override
  String nWords(int count) {
    return '$count mots';
  }

  @override
  String vocabularySubtitle(int total) {
    return '$total mots à découvrir';
  }

  @override
  String get vocabularySubtitleShort => 'Mots à découvrir';

  @override
  String nNew(int count) {
    return '$count nouveau';
  }

  @override
  String get reviewsDueSubtitle => 'Appuyez pour commencer la session';

  @override
  String get reviewNow => 'Réviser';

  @override
  String get studyNow => 'Étudier';

  @override
  String get reviewAndStudy => 'Réviser & étudier';

  @override
  String get viewDetail => 'Voir le détail';

  @override
  String get sessionReview => 'Révision de la session';

  @override
  String get reviewClozePrompt => 'Choisissez le mot qui convient à la phrase';

  @override
  String get sessionReviewEmpty => 'Vous n\'avez encore rien répondu.';

  @override
  String sessionReviewCount(int answered, int total) {
    return '$answered sur $total';
  }

  @override
  String get sessionReviewYourAnswer => 'Votre réponse';

  @override
  String get sessionReviewCorrectAnswer => 'Bonne réponse';

  @override
  String get sessionReviewChangeGrade => 'Modifier la note';

  @override
  String sessionReviewShowAll(int count) {
    return 'Afficher les $count sens';
  }

  @override
  String get sessionReviewShowLess => 'Afficher moins';

  @override
  String get ratingIncorrect => 'Incorrect';

  @override
  String get ratingCorrect => 'Correct';

  @override
  String get reviewKindKanjiWriting => 'Kanji · écriture';

  @override
  String get reviewKindVocabularySentence => 'Vocabulaire · phrase';

  @override
  String reviewDrawPrompt(String meaning) {
    return 'Dessinez le kanji pour : $meaning';
  }

  @override
  String get allCaughtUp => 'Tout est à jour !';

  @override
  String get allCaughtUpSubtitle =>
      'Revenez plus tard pour de nouvelles révisions';

  @override
  String get grammarChapters => 'Thèmes';

  @override
  String get japaneseBasics => 'Bases du japonais';

  @override
  String get japaneseBasicsSubtitle => 'Fondamentaux de la langue';

  @override
  String get grammarSubtitle => 'Bases & JLPT N5–N1';

  @override
  String get searchKanji => 'Rechercher un kanji';

  @override
  String get searchKanjiHint => 'Kanji, lecture ou signification…';

  @override
  String get searchKanjiPrompt =>
      'Rechercher par kanji, lecture ou signification';

  @override
  String get searchVocabulary => 'Rechercher un mot';

  @override
  String get searchVocabularyHint => 'Mot, lecture ou signification…';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String groupN(int n) {
    return 'Groupe $n';
  }

  @override
  String get practiceSettingsTitle => 'Réglages de pratique';

  @override
  String get practiceSettingsRecognition => 'Reconnaissance';

  @override
  String get recognitionStrict => 'Strict';

  @override
  String get recognitionNormal => 'Normal';

  @override
  String get recognitionLenient => 'Tolérant';

  @override
  String get practiceSettingsSessionLength => 'Durée de l\'entraînement libre';

  @override
  String get practiceSettingsMcqChoices => 'Options par question';

  @override
  String get sessionLengthHint => 'Prend effet à la prochaine session';

  @override
  String get practiceSettingsHint => 'Indice';

  @override
  String get hintMeaning => 'Signification';

  @override
  String get hintReadings => 'Lectures';

  @override
  String get hintBoth => 'Les deux';

  @override
  String get ghostKanjiLabel => 'Kanji fantôme';

  @override
  String get ghostKanjiSubtitle =>
      'Afficher le contour du kanji pendant le tracé';

  @override
  String get snapToReferenceLabel => 'Accrocher à la référence';

  @override
  String get snapToReferenceSubtitle =>
      'Remplacer les traits corrects par la référence propre';

  @override
  String get showStrokeCountLabel => 'Afficher le nombre de traits';

  @override
  String get showStrokeCountSubtitle =>
      'Afficher le nombre de traits comme indice';

  @override
  String get autoAdvanceLabel => 'Avance automatique';

  @override
  String get autoAdvanceSubtitle =>
      'Passer à la suite automatiquement, en notant chaque réponse à votre place';

  @override
  String get hintUsedFeedback => 'Indice utilisé · marqué comme raté';

  @override
  String get flashcardPractice => 'Cartes mémoire';

  @override
  String get mcqPractice => 'Choix multiple';

  @override
  String get freePractice => 'Entraînement libre';

  @override
  String get sentencePractice => 'Phrases';

  @override
  String get sentenceSettingsLabel => 'Exercice de phrases';

  @override
  String get showMcqFuriganaLabel => 'Furigana dans l\'énoncé';

  @override
  String get showMcqFuriganaSubtitle =>
      'Afficher la lecture au-dessus des kanji du mot';

  @override
  String get showSentenceFuriganaLabel => 'Furigana dans la phrase';

  @override
  String get showSentenceFuriganaSubtitle =>
      'Afficher la lecture au-dessus des kanji';

  @override
  String get showChoiceFuriganaLabel => 'Furigana dans les choix';

  @override
  String get showChoiceFuriganaSubtitle =>
      'Afficher la lecture dans les options de réponse';

  @override
  String get translationModeLabel => 'Traduction';

  @override
  String get translationModeAlways => 'Toujours';

  @override
  String get translationModeOnDemand => 'Bouton';

  @override
  String get translationModeNever => 'Jamais';

  @override
  String get nativeTranslationOnlyLabel => 'Ma langue uniquement';

  @override
  String get nativeTranslationOnlySubtitle =>
      'Ignorer les phrases sans traduction dans votre langue';

  @override
  String get japanese => 'Japonais';

  @override
  String get copyJapanese => 'Copier le japonais';

  @override
  String get copyTranslation => 'Copier la traduction';

  @override
  String get copiedToClipboard => 'Copié';

  @override
  String get kanjiInSentence => 'Kanji de cette phrase';

  @override
  String get wordsInSentence => 'Mots de cette phrase';

  @override
  String writtenAs(String form) {
    return 'ici $form';
  }

  @override
  String get viewSentence => 'Voir la phrase';

  @override
  String get copy => 'Copier';

  @override
  String get hide => 'Masquer';

  @override
  String get grammarPractice => 'S\'exercer';

  @override
  String get grammarMcqPrompt => 'Que signifie cette phrase ?';

  @override
  String get grammarBuilderPrompt => 'Reconstitue la phrase';

  @override
  String get grammarErrorDetectionPrompt => 'Quelle phrase est correcte ?';

  @override
  String get example => 'Exemple';

  @override
  String get showExampleLabel => 'Afficher l\'exemple';

  @override
  String get showExampleSubtitle =>
      'Afficher une phrase d\'exemple sur les flashcards de vocabulaire et de grammaire';

  @override
  String get speakPronunciation => 'Écouter la prononciation';

  @override
  String get settingsDetailedGrading => 'Notation détaillée';

  @override
  String get settingsDetailedGradingSubtitle =>
      'Noter avec À revoir / Difficile / Correct / Facile au lieu de Pas encore / Acquis';

  @override
  String get replayStrokeOrder => 'Rejouer l\'ordre des traits';

  @override
  String increaseSetting(String label) {
    return 'Augmenter $label';
  }

  @override
  String decreaseSetting(String label) {
    return 'Diminuer $label';
  }

  @override
  String get deckCaughtUp => 'À jour';

  @override
  String get deckNotStarted => 'Commencer';

  @override
  String get deckContinue => 'Continuer';

  @override
  String get onboardingWelcome => 'Bienvenue';

  @override
  String get onboardingLanguageBody =>
      'Choisissez la langue des définitions et des leçons. Vous pourrez en changer dans les Paramètres.';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingHookTitle => '750 mots, c\'est la moitié';

  @override
  String get onboardingHookBody =>
      'Les mots sont enseignés dans l\'ordre où ils s\'écrivent réellement, mesuré sur 18 millions de mots de japonais. Le premier niveau couvre à lui seul la moitié de tout ce qui s\'écrit.';

  @override
  String onboardingLevelWords(int level, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Niveau $level · $countString mots';
  }

  @override
  String get onboardingStudyTitle => 'Que voulez-vous apprendre ?';

  @override
  String get onboardingStudyBody =>
      'Activez ce que vous voulez sur votre écran d\'accueil. Rien n\'est verrouillé : vous pourrez ajouter le reste quand vous voudrez.';

  @override
  String get onboardingPaceTitle => 'Combien par jour ?';

  @override
  String get onboardingPaceBody =>
      'Nouveaux éléments par jour. Les révisions s\'ajoutent, et elles se stabilisent après quelques jours.';

  @override
  String onboardingPaceEstimate(int minutes) {
    return 'Environ $minutes minutes par jour';
  }

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingSkip => 'Configurer plus tard';

  @override
  String get onboardingPickOne => 'Choisissez-en au moins un pour continuer.';

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String intervalMinutes(int n) {
    return '$n min';
  }

  @override
  String intervalHours(int n) {
    return '$n h';
  }

  @override
  String intervalDays(int n) {
    return '$n j';
  }

  @override
  String intervalMonths(int n) {
    return '$n mois';
  }

  @override
  String get loadError =>
      'Impossible de charger ce contenu. Réessayez plus tard.';

  @override
  String widgetNextReview(String time) {
    return 'Prochaine à $time';
  }

  @override
  String get widgetKanjiOfTheDay => 'Kanji du jour';

  @override
  String get widgetResume => 'Reprendre';

  @override
  String get widgetAllLessonsRead => 'Toutes les leçons lues';

  @override
  String get widgetActivityRange => '20 dernières semaines';

  @override
  String get widgetLess => 'Moins';

  @override
  String get widgetMore => 'Plus';

  @override
  String get reminderChannelName => 'Rappels d\'étude';

  @override
  String get reminderChannelDescription =>
      'Un rappel par jour quand des révisions vous attendent';

  @override
  String reminderDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count révisions à faire',
      one: '$count révision à faire',
    );
    return '$_temp0';
  }

  @override
  String get reminderDueBody =>
      'Quelques minutes suffisent pour les garder en tête';

  @override
  String reminderStreakBody(int days) {
    return 'Gardez votre série de $days jours';
  }

  @override
  String reminderStreakTitle(int days) {
    return 'Ne perdez pas votre série de $days jours';
  }

  @override
  String get reminderStreakOnlyBody =>
      'Une courte séance aujourd\'hui suffit à la prolonger';

  @override
  String get settingsReminders => 'Rappels';

  @override
  String get settingsDailyReminder => 'Rappel quotidien';

  @override
  String get settingsReminderTime => 'Heure';

  @override
  String get settingsRemindersNote =>
      'Envoyé seulement quand des révisions sont à faire ou que votre série est en jeu.';

  @override
  String get remindersBlocked =>
      'Les notifications sont désactivées pour Manabi Do.';

  @override
  String get remindersOpenSystemSettings => 'Ouvrir les réglages';

  @override
  String get onboardingRemindersTitle => 'Un rappel chaque jour ?';

  @override
  String get onboardingRemindersBody =>
      'Une notification par jour, seulement quand des révisions vous attendent ou que votre série est en jeu. Modifiable à tout moment dans les réglages.';

  @override
  String get onboardingRemindMe => 'Me le rappeler';

  @override
  String get onboardingNotNow => 'Pas maintenant';

  @override
  String onboardingReminderAt(String time) {
    return 'Chaque jour à $time';
  }

  @override
  String get settingsColourTheme => 'Thème de couleurs';

  @override
  String get summarySessionComplete => 'Session terminée';

  @override
  String get summaryPracticeComplete => 'Entraînement terminé';

  @override
  String summaryReviewedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes révisées',
      one: '1 carte révisée',
    );
    return '$_temp0';
  }

  @override
  String get summaryAllDoneTitle => 'Les révisions du jour sont terminées';

  @override
  String summaryPracticeTitle(int got, int total) {
    return '$got sur $total justes';
  }

  @override
  String summaryMetaMixed(String time, int remembered, int again) {
    return '$time · $remembered retenues, $again à revoir';
  }

  @override
  String summaryMetaPerfect(String time) {
    return '$time · tout est retenu';
  }

  @override
  String get practiceModeTitle => 'Mode entraînement : non enregistré';

  @override
  String get practiceModeBody =>
      'Entraînez-vous autant que vous voulez. Votre planning ne change qu\'avec les révisions du jour, sur l\'accueil.';

  @override
  String get practiceModeGoToReviews => 'Aller aux révisions du jour';

  @override
  String get summaryFreePracticeNote =>
      'Entraînement libre. Rien ici ne modifie votre planning de révisions.';

  @override
  String summaryStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours de suite',
      one: '1 jour de suite',
    );
    return '$_temp0';
  }

  @override
  String summaryStreakToday(int days) {
    return 'Aujourd\'hui compte. Revenez demain pour passer à $days.';
  }

  @override
  String get summaryHowItWent => 'Bilan';

  @override
  String get summaryLookAgain => 'À revoir';

  @override
  String summaryAllAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count réponses',
      one: 'Voir la réponse',
    );
    return '$_temp0';
  }

  @override
  String get summaryYouChose => 'Votre choix';

  @override
  String get summaryHardNote => 'Juste, mais avec hésitation';

  @override
  String get summaryComingBack => 'Prochaines révisions';

  @override
  String get summaryLaterToday => 'plus tard aujourd\'hui';

  @override
  String get summaryTomorrow => 'demain';

  @override
  String get summaryLater => 'plus tard';

  @override
  String summaryNextAt(String time) {
    return 'prochaine à $time';
  }

  @override
  String summaryNextTomorrow(String time) {
    return 'prochaine demain à $time';
  }

  @override
  String summaryNextOn(String time) {
    return 'prochaine le $time';
  }

  @override
  String summaryStillDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count révisions restent à faire aujourd\'hui',
      one: '1 révision reste à faire aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get summaryContinue => 'Continuer les révisions';

  @override
  String summaryPracticeMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revoir les $count',
      one: 'La revoir',
    );
    return '$_temp0';
  }

  @override
  String summaryPracticeAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count à nouveau',
      one: 'La revoir',
    );
    return '$_temp0';
  }

  @override
  String get summaryDone => 'Terminé';

  @override
  String get summaryDoneForToday => 'Fini pour aujourd\'hui';

  @override
  String summaryRoomForMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore un peu ? $count nouveaux éléments sont prêts.',
      one: 'Encore un peu ? 1 nouvel élément est prêt.',
    );
    return '$_temp0';
  }

  @override
  String summaryLearnNew(int count) {
    return 'Apprendre $count nouveaux';
  }

  @override
  String get summaryGotIt => 'Je sais';

  @override
  String get summaryNotYet => 'Pas encore';
}
