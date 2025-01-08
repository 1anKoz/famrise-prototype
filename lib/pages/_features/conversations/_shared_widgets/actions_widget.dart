import 'package:famrise_mobile_app/pages/_features/conversations/_objects/action_obj.dart';
import 'package:flutter/material.dart';
import 'package:famrise_mobile_app/core/constants/fam_rise_color_palette.dart';

class ActionsWidget extends StatelessWidget {
  final List<ActionObj> actions;

  const ActionsWidget({Key? key, required this.actions}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      width: double.infinity,
      //TODO: After screen rotation the actions aren't centered
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
          bottom: 10,
        ),
        separatorBuilder: (context, index) {
          return const SizedBox(width: 20);
        },
        itemCount: actions.length,
        itemBuilder: (context, index) {
          return Container(
            width: 150,
            decoration: BoxDecoration(
              border: Border.all(
                color: FamRiseColorPalette.orangeSwatch[400]!,
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(
                  actions[index].coverUrl,
                ),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
