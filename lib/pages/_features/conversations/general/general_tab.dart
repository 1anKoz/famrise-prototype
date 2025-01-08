import 'package:famrise_mobile_app/pages/_features/conversations/_objects/action_obj.dart';
import 'package:famrise_mobile_app/pages/_features/conversations/_shared_widgets/actions_widget.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/fam_rise_color_palette.dart';

class GeneralTab extends StatefulWidget {
  @override
  State<GeneralTab> createState() => _GeneralTabState();
}

class _GeneralTabState extends State<GeneralTab> {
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

  @override
  Widget build(BuildContext context) {
    return Container(
        color: FamRiseColorPalette.orangeSwatch[100],
        child: Column(children: [
          ActionsWidget(
            actions: actions,
          ),
        ]));
  }
}
