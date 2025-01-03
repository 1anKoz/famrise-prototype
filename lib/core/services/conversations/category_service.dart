import 'package:famrise_mobile_app/core/models/conversations/category.dart';

class CategoryService {
  List<Category> getCategories() {
    return _mockCategories;
  }

  Category getCategoryById(String id) {
    return _mockCategories.firstWhere((category) => category.id == id);
  }

  final List<Category> _mockCategories = [
    Category(
      id: '1',
      name: 'General',
      coverUrl:
          'C:/Users/Dzbanki/Desktop/programowanie/_projekty/_mobile/Famrise/famrise_mobile_app/assets/images/category_covers/2255408.jpg',
    ),
    Category(
      id: '2',
      name: 'Family',
      coverUrl: '',
    ),
    Category(
      id: '3',
      name: 'Friends',
      coverUrl: '',
    ),
    Category(
      id: '4',
      name: 'Work',
      coverUrl: '',
    ),
    Category(
      id: '5',
      name: 'School',
      coverUrl: '',
    ),
  ];
}
