import 'package:famrise_mobile_app/core/models/conversations/casual/deck.dart';

import '../../enums/conversation_casual_category.dart';
import '../../enums/depth.dart';

class DeckService {
  List<Deck> getDecks() {
    return _mockDecks;
  }

  List<Deck> getDecksByCategory(ConversationCasualCategory category) {
    return _mockDecks.where((deck) => deck.category == category).toList();
  }

  Deck getDeckById(String id) {
    return _mockDecks.firstWhere((deck) => deck.id == id);
  }

  final List<Deck> _mockDecks = [
    Deck(
      id: '1',
      category: ConversationCasualCategory.Activities,
      depth: Depth.GetToKnow,
      isCompleted: false,
      name: 'Activities_1_GTK',
    ),
    Deck(
      id: '2',
      category: ConversationCasualCategory.Activities,
      depth: Depth.DevelopTrust,
      isCompleted: false,
      name: 'Activities_2_DT',
    ),
    Deck(
      id: '3',
      category: ConversationCasualCategory.Activities,
      depth: Depth.GetToKnow,
      isCompleted: false,
      name: 'Activities_3_GTK',
    ),
    Deck(
      id: '4',
      category: ConversationCasualCategory.Dreams,
      depth: Depth.GetToKnow,
      isCompleted: false,
      name: 'Friends_1_GTK',
    ),
    Deck(
      id: '5',
      category: ConversationCasualCategory.Dreams,
      depth: Depth.Soulmates,
      isCompleted: false,
      name: 'Friends_2_SMT',
    ),
    Deck(
      id: '6',
      category: ConversationCasualCategory.Dreams,
      depth: Depth.DevelopTrust,
      isCompleted: false,
      name: 'Friends_3_DT',
    ),
    Deck(
      id: '7',
      category: ConversationCasualCategory.FamilyRelationships,
      depth: Depth.Deepen,
      isCompleted: false,
      name: 'FamilyRelationships_1_DPN',
    ),
    Deck(
      id: '8',
      category: ConversationCasualCategory.FamilyRelationships,
      depth: Depth.Deepen,
      isCompleted: false,
      name: 'FamilyRelationships_2_DPN',
    ),
    Deck(
      id: '9',
      category: ConversationCasualCategory.FamilyRelationships,
      depth: Depth.Deepen,
      isCompleted: false,
      name: 'FamilyRelationships_3_DPN',
    ),
  ];
}
