import 'package:famrise_mobile_app/core/enums/language.dart';

class FieldsTranslation {
  final String id;
  final Language language;
  final String name;
  final String description;
  final List<String> questions;
  final String conversationCasualDeckId;

  FieldsTranslation(
      {required this.id,
      required this.language,
      required this.name,
      required this.description,
      required this.questions,
      required this.conversationCasualDeckId});
}
