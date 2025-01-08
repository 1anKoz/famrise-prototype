import 'package:famrise_mobile_app/core/models/conversations/category.dart';
import 'package:famrise_mobile_app/core/services/conversations/category_service.dart';
import 'package:famrise_mobile_app/pages/_features/conversations/_objects/action_obj.dart';
import 'package:famrise_mobile_app/pages/_features/conversations/_shared_widgets/actions_widget.dart';
import 'package:famrise_mobile_app/pages/_features/conversations/casual/widgets/category_list.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/fam_rise_color_palette.dart';

class CasualTab extends StatefulWidget {
  @override
  State<CasualTab> createState() => _CasualTabState();
}

class _CasualTabState extends State<CasualTab> {
  List<ActionObj> actions = [
    ActionObj(
      id: '1',
      name: 'General',
      coverUrl: 'assets/images/category_covers/2255408.jpg',
    ),
    ActionObj(
      id: '2',
      name: 'Family',
      coverUrl: 'assets/images/category_covers/3835140.jpg',
    ),
    ActionObj(
      id: '3',
      name: 'Friends',
      coverUrl: 'assets/images/category_covers/7171357.jpg',
    ),
    ActionObj(
      id: '4',
      name: 'Work',
      coverUrl: 'assets/images/category_covers/7204482.jpg',
    ),
    ActionObj(
      id: '5',
      name: 'School',
      coverUrl: 'assets/images/category_covers/7291763.jpg',
    ),
  ];

  List<Category> categories = CategoryService().getCategories();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FamRiseColorPalette.orangeSwatch[100],
      child: SingleChildScrollView(
        child: Column(
          children: [
            ActionsWidget(actions: actions),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: FamRiseColorPalette.orangeSwatch[400],
                    thickness: 2.0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'Conversation topics',
                    style: TextStyle(
                      color: FamRiseColorPalette.tealSwatch[400],
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: FamRiseColorPalette.orangeSwatch[400],
                    thickness: 2.0,
                  ),
                ),
              ],
            ),
            CategoryList(categories: categories)
          ],
        ),
      ),
    );
  }
}
