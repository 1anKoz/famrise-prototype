import 'package:famrise_mobile_app/core/constants/fam_rise_color_palette.dart';
import 'package:famrise_mobile_app/core/services/conversations/category_service.dart';
import 'package:flutter/material.dart';

CategoryService _categoryService = CategoryService();

class ConversationsPage extends StatelessWidget {
  const ConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FamRiseColorPalette.orangeSwatch[100],
      child: Center(
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            SizedBox(
                height: 130,
                width: double.infinity,
                child: ListView.separated(
                  itemCount: _categoryService.getCategories().length,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                  ),
                  separatorBuilder: (context, index) {
                    return const SizedBox(width: 20);
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: FamRiseColorPalette.tealSwatch[400]!,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    );
                  },
                )),
          ],
        ),
      ),
    );
  }
}
