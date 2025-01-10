import 'package:famrise_mobile_app/core/enums/conversation_casual_category.dart';
import 'package:famrise_mobile_app/core/objects/conversation_category_tile.dart';
import 'package:flutter/material.dart';

class DecksPage extends StatelessWidget {
  final ConversationCasualCategory category;

  const DecksPage({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      body: Center(
        child: Text('Content for ${category.name}'),
      ),
    );
  }
}
