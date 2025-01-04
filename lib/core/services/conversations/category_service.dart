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
      coverUrl: 'assets/images/category_covers/2255408.jpg',
    ),
    Category(
      id: '2',
      name: 'Family',
      coverUrl: 'assets/images/category_covers/3835140.jpg',
    ),
    Category(
      id: '3',
      name: 'Friends',
      coverUrl: 'assets/images/category_covers/7171357.jpg',
    ),
    Category(
      id: '4',
      name: 'Work',
      coverUrl: 'assets/images/category_covers/7204482.jpg',
    ),
    Category(
      id: '5',
      name: 'School',
      coverUrl: 'assets/images/category_covers/7291763.jpg',
    ),
  ];
}
