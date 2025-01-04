import 'package:flutter/material.dart';
import 'package:famrise_mobile_app/core/models/conversations/category.dart';
import 'package:famrise_mobile_app/core/constants/fam_rise_color_palette.dart';

class ActionsWidget extends StatelessWidget {
  final List<Category> categories;

  const ActionsWidget({Key? key, required this.categories}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
      separatorBuilder: (context, index) {
        return const SizedBox(width: 20);
      },
      itemCount: categories.length,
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
                categories[index].coverUrl,
              ),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}
