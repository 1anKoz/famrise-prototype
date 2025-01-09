import 'package:famrise_mobile_app/core/objects/conversation_category_tile.dart';
import 'package:famrise_mobile_app/core/services/conversations/category_service.dart';
import 'package:famrise_mobile_app/core/objects/conversation_actions.dart';
import 'package:famrise_mobile_app/pages/_features/conversations/_shared_widgets/actions_widget.dart';
import 'package:famrise_mobile_app/pages/_features/conversations/casual/widgets/category_list.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/fam_rise_color_palette.dart';

class CasualTab extends StatefulWidget {
  @override
  State<CasualTab> createState() => _CasualTabState();
}

class _CasualTabState extends State<CasualTab> {
  List<ConversationActions> actions = [
    ConversationActions(
      id: '1',
      name: 'Randomise',
      coverUrl: 'assets/images/category_covers/Activities.jpg',
    ),
    ConversationActions(
      id: '2',
      name: 'Notes',
      coverUrl: 'assets/images/category_covers/Dreams.jpg',
    ),
    ConversationActions(
      id: '3',
      name: 'Statistics',
      coverUrl: 'assets/images/category_covers/Future.jpg',
    ),
    ConversationActions(
      id: '4',
      name: 'I don\'t know',
      coverUrl: 'assets/images/category_covers/World View.jpg',
    ),
    ConversationActions(
      id: '5',
      name: 'slfskgf',
      coverUrl: 'assets/images/category_covers/Get To Know.jpg',
    ),
  ];

  List<ConversationCategoryTile> categories = CategoryService().getCategories();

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
