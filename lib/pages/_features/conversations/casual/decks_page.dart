import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';
import 'package:famrise_mobile_app/core/enums/language.dart';
import 'package:famrise_mobile_app/core/models/conversations/casual/fields_translation.dart';
import 'package:famrise_mobile_app/core/services/conversations/deck_service.dart';
import 'package:famrise_mobile_app/core/services/conversations/fields_translation_service.dart';
import 'package:flutter/material.dart';

import '../../../../core/models/conversations/casual/deck.dart';

class DecksPage extends StatelessWidget {
  final ConversationCasualCategory category;

  DecksPage({Key? key, required this.category}) : super(key: key);

  late final List<Deck> decks;
  late final List<FieldsTranslation> fieldsTranslations;

  @override
  Widget build(BuildContext context) {
    decks = DeckService().getDecksByCategory(category);
    fieldsTranslations = [];
    for (var deck in decks) {
      var translations = FieldsTranslationService()
          .getFieldsTranslationsByDeckId(deck.id, Language.pl);
      fieldsTranslations
          .addAll(translations); // Assuming `translations` is a list
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      body: Center(
        child: Column(
          children: fieldsTranslations
              .map((translation) => Text(translation.name))
              .toList(),
        ),
      ),
    );
  }
}
