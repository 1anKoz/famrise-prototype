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
            Text("Conversations Page"),
            SizedBox(
                height: 200,
                width: 200,
                child: ListView.separated(
                  itemCount: _categoryService.getCategories().length,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                  ),
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 20),
                  itemBuilder: (context, index) => Container(
                    width: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      image: DecorationImage(
                        image: AssetImage(
                          _categoryService.getCategories()[index].coverUrl,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        _categoryService.getCategories()[index].name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
