import 'package:famrise_mobile_app/core/constants/fam_rise_color_palette.dart';
import 'package:famrise_mobile_app/core/models/conversations/category.dart';
import 'package:famrise_mobile_app/core/services/conversations/category_service.dart';
import 'package:flutter/material.dart';

CategoryService _categoryService = CategoryService();
List<Category> _categories = _categoryService.getCategories();

class ConversationsPage extends StatefulWidget {
  const ConversationsPage({super.key});

  @override
  _ConversationsPageState createState() => _ConversationsPageState();
}

class _ConversationsPageState extends State<ConversationsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: FamRiseColorPalette.orangeSwatch[100],
            //TODO: Add some animations and/or shadows to the tabbar buttons so that it will switch more smoothly
            child: Padding(
              padding: const EdgeInsets.only(
                top: 8.0,
                bottom: 8.0,
              ),
              child: TabBar(
                controller: _tabController,
                dividerColor: Colors.transparent,
                tabs: [
                  Container(
                    decoration: BoxDecoration(
                      color: _tabController.index == 0
                          ? FamRiseColorPalette.orangeSwatch[400]
                          : FamRiseColorPalette.orangeSwatch[200],
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: _tabController.index == 0
                              ? FamRiseColorPalette.tealSwatch[100]!
                              : Colors.transparent,
                          blurRadius: 4.0,
                          offset: Offset(0, 2.0),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8.0,
                        right: 8.0,
                      ),
                      child: Tab(
                        text: "Casual Talks",
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: _tabController.index == 1
                          ? FamRiseColorPalette.orangeSwatch[400]
                          : FamRiseColorPalette.orangeSwatch[200],
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: _tabController.index == 1
                              ? FamRiseColorPalette.tealSwatch[100]!
                              : Colors.transparent,
                          blurRadius: 4.0,
                          offset: Offset(0, 2.0),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8.0,
                        right: 8.0,
                      ),
                      child: Tab(
                        text: "Weekly Talks",
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: _tabController.index == 2
                          ? FamRiseColorPalette.orangeSwatch[400]
                          : FamRiseColorPalette.orangeSwatch[200],
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: _tabController.index == 2
                              ? FamRiseColorPalette.tealSwatch[100]!
                              : Colors.transparent,
                          blurRadius: 4.0,
                          offset: Offset(0, 2.0),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8.0,
                        right: 8.0,
                      ),
                      child: Tab(
                        text: "Hard Talks",
                      ),
                    ),
                  ),
                ],
                indicatorColor: Colors.transparent,
                labelColor: FamRiseColorPalette.tealSwatch[400],
                unselectedLabelColor: FamRiseColorPalette.tealSwatch[400],
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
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
    );
  }
}

// class _actionsWidget extends StatelessWidget {
//   const _actionsWidget({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//         height: 130,
//         width: double.infinity,
//         child: ListView.separated(
//           itemCount: _categories.length,
//           scrollDirection: Axis.horizontal,
//           //TODO: Top padding changes the height of the list view
//           padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
//           separatorBuilder: (context, index) {
//             return const SizedBox(width: 20);
//           },
//           itemBuilder: (context, index) {
//             return Container(
//               width: 150,
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   color: FamRiseColorPalette.tealSwatch[400]!,
//                   width: 2.0,
//                 ),
//                 borderRadius: BorderRadius.circular(16),
//                 image: DecorationImage(
//                   image: AssetImage(
//                     _categories[index].coverUrl,
//                   ),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             );
//           },
//         ));
//   }
// }
