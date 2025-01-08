import 'package:famrise_mobile_app/core/models/conversations/category.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/fam_rise_color_palette.dart';

class CategoryList extends StatelessWidget {
  final List<Category> categories;

  const CategoryList({Key? key, required this.categories}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200, // Maximum width of each grid item
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 4 / 5, // Aspect ratio of each grid item
      ),
      itemCount: categories.length, // Number of items in the grid
      itemBuilder: (BuildContext context, int index) {
        return Container(
          width: 150,
          decoration: BoxDecoration(
            border: Border.all(
              color: FamRiseColorPalette.tealSwatch[400]!,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: AssetImage(
                categories[index].coverUrl,
              ),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}
