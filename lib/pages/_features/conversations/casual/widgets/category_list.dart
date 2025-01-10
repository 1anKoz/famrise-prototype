import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';
import 'package:famrise_mobile_app/core/objects/conversation_category_tile.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/fam_rise_color_palette.dart';
import '../decks_page.dart';

class CategoryList extends StatelessWidget {
  final List<ConversationCategoryTile> categories;

  const CategoryList({Key? key, required this.categories}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get the screen width
    double screenWidth = MediaQuery.of(context).size.width;

    // Calculate the number of columns based on the screen width
    int crossAxisCount;
    if (screenWidth < 600) {
      crossAxisCount = 2; // Small screens
    } else if (screenWidth < 1200) {
      crossAxisCount = 3; // Medium screens
    } else {
      crossAxisCount = 4; // Large screens
    }

    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount, // Number of columns
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 4 / 5, // Aspect ratio of each grid item
      ),
      itemCount: categories.length, // Number of items in the grid
      itemBuilder: (BuildContext context, int index) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    DecksPage(category: categories[index].category),
              ),
            );
          },
          child: Container(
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
          ),
        );
      },
    );
  }
}
