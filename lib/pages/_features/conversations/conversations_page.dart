import 'package:famrise_mobile_app/core/constants/fam_rise_color_palette.dart';
import 'package:famrise_mobile_app/core/models/conversations/category.dart';
import 'package:famrise_mobile_app/core/services/conversations/category_service.dart';
import 'package:flutter/material.dart';

CategoryService _categoryService = CategoryService();
List<Category> _categories = _categoryService.getCategories();

class ConversationsPage extends StatelessWidget {
  const ConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Number of tabs
      child: Scaffold(
        body: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: FamRiseColorPalette.orangeSwatch[100],
                border: Border(
                  bottom: BorderSide(
                    color: FamRiseColorPalette.orangeSwatch[400]!,
                    width: 2.0,
                  ),
                  left: BorderSide(
                    color: FamRiseColorPalette.orangeSwatch[400]!,
                    width: 2.0,
                  ),
                  right: BorderSide(
                    color: FamRiseColorPalette.orangeSwatch[400]!,
                    width: 2.0,
                  ),
                  top: BorderSide(
                    color: FamRiseColorPalette.orangeSwatch[400]!,
                    width: 2.0,
                  ),
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: TabBar(
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(
                    text: "Casual Talks",
                    // icon: Icon(Icons.table_bar),
                  ),
                  Tab(
                    text: "Weekly Talks",
                    // icon: Icon(Icons.calendar_month),
                  ),
                  Tab(
                    text: "Hard Talks",
                    // icon: Icon(Icons.warning),
                  ),
                ],
                indicatorColor: FamRiseColorPalette.tealSwatch[400],
                labelColor: FamRiseColorPalette.tealSwatch[400],
                unselectedLabelColor: FamRiseColorPalette.tealSwatch[200],
              ),
            ),
            Expanded(
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                children: [
                  Container(
                      color: FamRiseColorPalette.orangeSwatch[100],
                      child: Text("Content for Tab 1")),
                  Center(child: Text("Content for Tab 2")),
                  Center(child: Text("Content for Tab 3")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _actionsWidget extends StatelessWidget {
  const _actionsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 130,
        width: double.infinity,
        child: ListView.separated(
          itemCount: _categories.length,
          scrollDirection: Axis.horizontal,
          //TODO: Top padding changes the height of the list view
          padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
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
                image: DecorationImage(
                  image: AssetImage(
                    _categories[index].coverUrl,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        ));
  }
}
