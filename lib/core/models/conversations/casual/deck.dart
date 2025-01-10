import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';
import '../../../enums/depth.dart';

class Deck {
  final String id;
  final ConversationCasualCategory category;
  final Depth depth;
  final bool isCompleted;
  final String name;

  Deck(
      {required this.id,
      required this.category,
      required this.depth,
      required this.isCompleted,
      required this.name});
}
