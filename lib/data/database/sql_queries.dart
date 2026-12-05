import 'package:favorite_phrases/data/database/tables.dart';

// PHRASES QUERIES
final selectAllPhrasesQuery = '''
  SELECT
    p.$phraseId,
    p.$phraseText,
    p.$phraseSource,
    p.$phraseIsFavorite,
    p.$phraseCreatedAt,
    f.$feelingName
  FROM $phrasesTableName p
  JOIN $feelingsTableName f 
  ON p.$phraseFeelingFk = f.$feelingId
''';

final selectPhrasesByFeelingQuery = '''
  SELECT
    p.$phraseId,
    p.$phraseText,
    p.$phraseSource,
    p.$phraseIsFavorite,
    p.$phraseCreatedAt,
    f.$feelingName
  FROM $phrasesTableName p
  JOIN $feelingsTableName f ON p.$phraseFeelingFk = f.$feelingId
  WHERE f.$feelingName = ?
  ''';

final selectFavoritePhrasesQuery = '''
  SELECT
    p.$phraseId,
    p.$phraseText,
    p.$phraseSource,
    p.$phraseIsFavorite,
    p.$phraseCreatedAt,
    f.$feelingName
  FROM $phrasesTableName p
  JOIN $feelingsTableName f ON p.$phraseFeelingFk = f.$feelingId
  WHERE p.$phraseIsFavorite = 1
''';

final selectPhraseByIdQuery = '''
  SELECT
    p.$phraseId,
    p.$phraseText,
    p.$phraseSource,
    p.$phraseIsFavorite,
    p.$phraseCreatedAt,
    f.$feelingName
  FROM $phrasesTableName p
  JOIN $feelingsTableName f ON p.$phraseFeelingFk = f.$feelingId
  WHERE p.$phraseId = ?
''';

// AMOUNT PHRASES QUERIES
final incrementAmountPhrasesQuery = '''
  UPDATE $amountPhrasesTableName
  SET $amountValue = $amountValue + 1
  WHERE $amountId = ?
''';

final decrementAmountPhrasesQuery = '''
  UPDATE $amountPhrasesTableName
  SET $amountValue = $amountValue - 1
  WHERE $amountId = ?
''';