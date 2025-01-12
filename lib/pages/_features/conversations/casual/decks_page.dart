import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';
import 'package:famrise_mobile_app/core/enums/language.dart';
import 'package:famrise_mobile_app/core/services/conversations/casual_deck_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/dtos/deck_dto.dart';

class DecksPage extends StatelessWidget {
  final ConversationCasualCategory category;

  DecksPage({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final casualDeckService = Provider.of<CasualDeckService>(context);
    final List<DeckDto> decks =
        casualDeckService.getDecksByCategory(category, Language.pl);

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      body: Center(
        child: Column(
          children: decks
              .map(
                (deck) => ListTile(
                  title: Text(deck.deck.depth.toString()),
                  subtitle: Text(deck.fieldsTranslation.name),
                  onTap: () {
                    // Navigate to the deck page
                  },
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
