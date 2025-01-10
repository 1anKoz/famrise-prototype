import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';

class ConversationCategoryTile {
  final String name;
  final ConversationCasualCategory category;
  final String coverUrl;

  ConversationCategoryTile(
      {required this.name, required this.category, required this.coverUrl});
}
