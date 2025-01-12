import '../enums/language.dart';
import '../models/conversations/casual/fields_translation.dart';

class ConversationCasualFieldsTranslationRepository {
  List<FieldsTranslation> getFieldsTranslations() {
    return _mockFieldsTranslations;
  }

  List<FieldsTranslation> getFieldsTranslationsByDeckId(
      String deckId, Language language) {
    return _mockFieldsTranslations
        .where((fieldsTranslation) =>
            fieldsTranslation.deckId == deckId &&
            fieldsTranslation.language == language)
        .toList();
  }

  //TODO: Properly handle the case when the translation is not found
  FieldsTranslation? getFieldsTranslation(String id, Language language) {
    return _mockFieldsTranslations.firstWhere(
      (fieldsTranslation) =>
          fieldsTranslation.deckId == id &&
          fieldsTranslation.language == language,
      orElse: () => FieldsTranslation(
        id: '',
        language: language,
        name: '',
        description: '',
        questions: [],
        deckId: '',
      ),
    );
  }

  final List<FieldsTranslation> _mockFieldsTranslations = [
    // Translations for Deck 1
    FieldsTranslation(
      id: '1',
      language: Language.en,
      name: 'Activities 1 - Get To Know',
      description: 'Questions to get to know each other better.',
      questions: [
        'What is your favorite hobby?',
        'How do you like to spend your weekends?',
      ],
      deckId: '1',
    ),
    FieldsTranslation(
      id: '2',
      language: Language.pl,
      name: 'Aktywności 1 - Poznajmy się',
      description: 'Pytania, aby lepiej się poznać.',
      questions: [
        'Jakie jest twoje ulubione hobby?',
        'Jak lubisz spędzać weekendy?',
      ],
      deckId: '1',
    ),
    // Translations for Deck 2
    FieldsTranslation(
      id: '3',
      language: Language.en,
      name: 'Activities 2 - Develop Trust',
      description: 'Questions to develop trust.',
      questions: [
        'What is your biggest fear?',
        'Who do you trust the most?',
      ],
      deckId: '2',
    ),
    FieldsTranslation(
      id: '4',
      language: Language.pl,
      name: 'Aktywności 2 - Rozwijaj Zaufanie',
      description: 'Pytania, aby rozwijać zaufanie.',
      questions: [
        'Jaki jest twój największy strach?',
        'Komu najbardziej ufasz?',
      ],
      deckId: '2',
    ),
    // Translations for Deck 4
    FieldsTranslation(
      id: '5',
      language: Language.en,
      name: 'Friends 1 - Get To Know',
      description: 'Questions to get to know your friends better.',
      questions: [
        'What do you value most in a friendship?',
        'How did you meet your best friend?',
      ],
      deckId: '4',
    ),
    FieldsTranslation(
      id: '6',
      language: Language.pl,
      name: 'Przyjaciele 1 - Poznajmy się',
      description: 'Pytania, aby lepiej poznać swoich przyjaciół.',
      questions: [
        'Co najbardziej cenisz w przyjaźni?',
        'Jak poznałeś swojego najlepszego przyjaciela?',
      ],
      deckId: '4',
    ),
    // Translations for Deck 7
    FieldsTranslation(
      id: '7',
      language: Language.en,
      name: 'Family Relationships 1 - Deepen',
      description: 'Questions to deepen family relationships.',
      questions: [
        'What is your favorite family tradition?',
        'How do you handle conflicts in your family?',
      ],
      deckId: '7',
    ),
    FieldsTranslation(
      id: '8',
      language: Language.pl,
      name: 'Relacje Rodzinne 1 - Pogłębianie',
      description: 'Pytania, aby pogłębić relacje rodzinne.',
      questions: [
        'Jaka jest twoja ulubiona tradycja rodzinna?',
        'Jak radzisz sobie z konfliktami w rodzinie?',
      ],
      deckId: '7',
    ),
  ];
}
