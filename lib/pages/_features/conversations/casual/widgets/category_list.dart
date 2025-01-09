import 'package:famrise_mobile_app/core/objects/conversation_category_tile.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/fam_rise_color_palette.dart';

class CategoryList extends StatelessWidget {
  final List<ConversationCategoryTile> categories;

  const CategoryList({Key? key, required this.categories}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //TODO: Check if the grid is properly responsive on different screen sizes
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 300, // Maximum width of each grid item
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 4 / 5, // Aspect ratio of each grid item
      ),
      itemCount: categories.length, // Number of items in the grid
      itemBuilder: (BuildContext context, int index) {
        return Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: FamRiseColorPalette.tealSwatch[400]!,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  categories[index].coverUrl,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 4.0, horizontal: 8.0),
                  decoration: BoxDecoration(
                    color:
                        FamRiseColorPalette.tealSwatch[400]!.withOpacity(0.8),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(14),
                      bottomRight: Radius.circular(14),
                    ),
                  ),
                  child: Text(
                    categories[index].name,
                    style: TextStyle(
                      color: FamRiseColorPalette.orangeSwatch[500],
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
