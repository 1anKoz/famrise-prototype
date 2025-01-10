import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';
import 'package:famrise_mobile_app/core/objects/conversation_category_tile.dart';

class CategoryService {
  List<ConversationCategoryTile> getCategories() {
    return _mockCasualCategories;
  }

  final List<ConversationCategoryTile> _mockCasualCategories = [
    for (var category in ConversationCasualCategory.values)
      ConversationCategoryTile(
        name: ConversationCasualCategoryValues.values[category]!,
        category: category,
        coverUrl:
            'assets/images/category_covers/${ConversationCasualCategoryValues.values[category]!}.jpg',
      )
  ];
}
