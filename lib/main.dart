import 'package:famrise_mobile_app/core/constants/fam_rise_color_palette.dart';
import 'package:famrise_mobile_app/pages/_features/conversations/conversations_page.dart';
import 'package:famrise_mobile_app/shared/layout/base_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/repositories/conversation_casual_deck_repository.dart';
import 'core/repositories/conversation_casual_fields_translation_repository.dart';
import 'core/services/conversations/casual_deck_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<ConversationCasualDeckRepository>(
          create: (_) => ConversationCasualDeckRepository(),
        ),
        Provider<ConversationCasualFieldsTranslationRepository>(
          create: (_) => ConversationCasualFieldsTranslationRepository(),
        ),
        ProxyProvider2<ConversationCasualDeckRepository,
            ConversationCasualFieldsTranslationRepository, CasualDeckService>(
          update: (_, deckRepo, fieldsRepo, __) => CasualDeckService(
            deckRepository: deckRepo,
            fieldsTranslationRepository: fieldsRepo,
          ),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BaseLayout(body: ConversationsPage()));
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FamRiseColorPalette.orangeSwatch[100],
      child: Center(
        child: Text("Home Page"),
      ),
    );
  }
}
