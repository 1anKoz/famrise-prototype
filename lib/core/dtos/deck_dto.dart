import 'package:famrise_mobile_app/core/models/conversations/casual/deck.dart';
import 'package:famrise_mobile_app/core/models/conversations/casual/fields_translation.dart';

class DeckDto {
  final Deck deck;
  final FieldsTranslation fieldsTranslation;

  DeckDto({required this.deck, required this.fieldsTranslation});
}
