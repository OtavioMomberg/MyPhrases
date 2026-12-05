// FEELINGS TABLE
const feelingsTableName = "feelings";
const feelingId = "id";
const feelingName = "feeling";

final feelingsTable = '''
  CREATE TABLE IF NOT EXISTS $feelingsTableName (
    $feelingId INTEGER PRIMARY KEY,
    $feelingName TEXT UNIQUE NOT NULL
  )
''';

// PHRASES TABLE
const phrasesTableName = "phrases";
const phraseId = "id";
const phraseText = "phrase";
const phraseSource = "source";
const phraseIsFavorite = "is_favorite";
const phraseCreatedAt = "created_at";
const phraseFeelingFk = "feeling_fk";

final phrasesTable = '''
  CREATE TABLE IF NOT EXISTS $phrasesTableName (
    $phraseId INTEGER PRIMARY KEY AUTOINCREMENT,
    $phraseText TEXT NOT NULL,
    $phraseSource TEXT NOT NULL,
    $phraseIsFavorite INTEGER NOT NULL DEFAULT 0,
    $phraseCreatedAt TEXT NOT NULL,
    $phraseFeelingFk INTEGER NOT NULL DEFAULT 1 REFERENCES $feelingsTableName($feelingId)
  )
''';

// AMOUNT PHRASES TABLE
const amountPhrasesTableName = "amount_phrases";
const amountId = "id";
const amountValue = "amount";

final amountPhrasesTable = '''
  CREATE TABLE IF NOT EXISTS $amountPhrasesTableName (
    $amountId INTEGER PRIMARY KEY,
    $amountValue INTEGER NOT NULL
  )
''';