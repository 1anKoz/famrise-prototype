import 'package:famrise_mobile_app/core/dtos/deck_dto.dart';
import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';
import 'package:famrise_mobile_app/core/enums/language.dart';
import 'package:famrise_mobile_app/core/models/conversations/casual/fields_translation.dart';
import 'package:famrise_mobile_app/core/repositories/conversation_casual_deck_repository.dart';
import 'package:famrise_mobile_app/core/repositories/conversation_casual_fields_translation_repository.dart';

import '../../models/conversations/casual/deck.dart';

class CasualDeckService {
  final ConversationCasualDeckRepository _deckRepository;
  final ConversationCasualFieldsTranslationRepository
      _fieldsTranslationRepository;

  CasualDeckService(
      {required ConversationCasualDeckRepository deckRepository,
      required ConversationCasualFieldsTranslationRepository
          fieldsTranslationRepository})
      : _deckRepository = deckRepository,
        _fieldsTranslationRepository = fieldsTranslationRepository;

  List<DeckDto> getDecksByCategory(
      ConversationCasualCategory category, Language language) {
    List<DeckDto> deckDtos = [];

    List<Deck> decks = _deckRepository.getDecksByCategory(category);
    for (Deck deck in decks) {
      var fieldsTranslation =
          _fieldsTranslationRepository.getFieldsTranslation(deck.id, language);

      if (fieldsTranslation == null || fieldsTranslation.questions.isEmpty) {
        continue;
      }

      deckDtos.add(DeckDto(
        deck: deck,
        fieldsTranslation: fieldsTranslation,
      ));
    }

    deckDtos.sort((a, b) => a.deck.depth.index.compareTo(b.deck.depth.index));

    return deckDtos;
  }

  DeckDto getDeckById(String id, Language language) {
    Deck deck = _deckRepository.getDeckById(id);
    FieldsTranslation? fieldsTranslation =
        _fieldsTranslationRepository.getFieldsTranslation(id, language);

    if (fieldsTranslation == null) {
      throw Exception('Fields translation not found for deck with id: $id');
    }

    return DeckDto(
      deck: deck,
      fieldsTranslation: fieldsTranslation,
    );
  }
}
