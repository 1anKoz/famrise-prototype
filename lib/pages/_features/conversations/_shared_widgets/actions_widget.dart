import 'package:famrise_mobile_app/core/objects/conversation_actions.dart';
import 'package:flutter/material.dart';
import 'package:famrise_mobile_app/core/constants/fam_rise_color_palette.dart';

class ActionsWidget extends StatelessWidget {
  final List<ConversationActions> actions;

  const ActionsWidget({Key? key, required this.actions}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate the total width of all items
        double totalWidth = actions.length * 150 +
            (actions.length - 1) * 20 +
            40; // 150 is the width of each item, 20 is the separator width, 40 is the padding

        // Check if the total width is less than the available width
        bool isScrollable = totalWidth > constraints.maxWidth;

        return SizedBox(
          height: 120,
          width: double.infinity,
          child: isScrollable
              ? ListView.separated(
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
                      ),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              actions[index].coverUrl,
                              width: 150,
                              height: 120,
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
                                color: FamRiseColorPalette.orangeSwatch[500]!
                                    .withOpacity(0.8),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(14),
                                  bottomRight: Radius.circular(14),
                                ),
                              ),
                              child: Text(
                                actions[index].name,
                                style: TextStyle(
                                  color: FamRiseColorPalette.tealSwatch[500],
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
              : Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: actions.map((action) {
                      return Container(
                        width: 150,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: FamRiseColorPalette.orangeSwatch[400]!,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                action.coverUrl,
                                width: 150,
                                height: 120,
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
                                  color: FamRiseColorPalette.orangeSwatch[500]!
                                      .withOpacity(0.8),
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(14),
                                    bottomRight: Radius.circular(14),
                                  ),
                                ),
                                child: Text(
                                  action.name,
                                  style: TextStyle(
                                    color: FamRiseColorPalette.tealSwatch[500],
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
        );
      },
    );
  }
}
