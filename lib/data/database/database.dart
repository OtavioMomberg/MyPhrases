import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:favorite_phrases/core/exports/export_to_db.dart';

typedef Phrases = Future<List<Phrase>>;
typedef Feelings = Future<List<Feeling>>;

final class AppDatabase._() {
  Database? _db;

  static final _instance = AppDatabase._();
  factory instance() => _instance;

  Future<Database> get database async {
    if (_db != null) {
      return _db!;
    }
    _db = await _createDatabase();
    return _db!;
  }

  Future<Database> _createDatabase() async {
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, "favorite_phrases.db");
    final database = await openDatabase(
      databasePath,
      version: 1,
      onConfigure: (db) async {
        await db.execute("PRAGMA foreign_keys = ON");
      },
      onCreate: (db, version) async {
        await db.execute(feelingsTable);
        await db.execute(phrasesTable);
        await db.execute(amountPhrasesTable);

        await db.transaction((txn) async {
          for (final feeling in FeelingsSource.defaultFeelings) {
            await txn.insert(
              feelingsTableName,
              {
                feelingId: feeling.id,
                feelingName: feeling.feeling
              },
              conflictAlgorithm: .ignore,
            );
          }
          await txn.insert(
            amountPhrasesTableName,
            {amountId: 1, amountValue: 0},
            conflictAlgorithm: .ignore,
          );
        });
      },
    );
    return database;
  }

  //---------------------------------------------------------------------------------------------
  //                                      SELECT
  //---------------------------------------------------------------------------------------------

  Phrases selectAllPhrases() async {
    final db = await database;
    final data = await db.rawQuery(selectAllPhrasesQuery);

    return _phrases(data: data);
  }

  Phrases selectPhrasesByFeeling({required String feeling}) async {
    final db = await database;
    final data = await db.rawQuery(
      selectPhrasesByFeelingQuery,
      [feeling],
    );

    return _phrases(data: data);
  }

  Phrases selectFavoritePhrases() async {
    final db = await database;
    final data = await db.rawQuery(selectFavoritePhrasesQuery);

    return _phrases(data: data);
  }

  Future<Phrase?> selectPhraseById({required int id}) async {
    final db = await database;
    final data = await db.rawQuery(
      selectPhraseByIdQuery,
      [id],
    );

    return _phrases(data: data).firstOrNull;
  }

  Feelings selectFeelings() async {
    final db = await database;
    final data = await db.query(
      feelingsTableName,
      orderBy: "$feelingId ASC",
    );

    return data.map(
      (e) => Feeling(
        id: e[feelingId] as int, 
        feeling: e[feelingName] as String,
      ),
    ).toList();
  }

  //---------------------------------------------------------------------------------------------
  //                                      INSERT
  //---------------------------------------------------------------------------------------------

  Future<int> insertPhrase({required Phrase phrase}) async {
    final db = await database;
    final timestamp = DateTime.now().toIso8601String();

    return db.transaction((txn) async {
      final feelingFk = _getFeelingFK(txn: txn, phrase: phrase);

      final insertedId = await txn.insert(
        phrasesTableName,
        {
          phraseText: phrase.phrase,
          phraseSource: phrase.source,
          phraseIsFavorite: phrase.isFavorite ? 1 : 0,
          phraseCreatedAt: timestamp,
          phraseFeelingFk: feelingFk,
        },
      );

      await txn.rawUpdate(
        incrementAmountPhrasesQuery,
        [1],
      );

      return insertedId;
    });
  }

  //---------------------------------------------------------------------------------------------
  //                                      UPDATE
  //---------------------------------------------------------------------------------------------

  Future<int> updatePhrase({required Phrase phrase}) async {
    if (phrase.id == null) {
      throw ArgumentError("Phrase.id cannot be null when updating a phrase.");
    }

    final db = await database;

    return db.transaction((txn) async {
      final feelingFk = _getFeelingFK(txn: txn, phrase: phrase);

      return txn.update(
        phrasesTableName,
        {
          phraseText: phrase.phrase,
          phraseSource: phrase.source,
          phraseIsFavorite: phrase.isFavorite ? 1 : 0,
          phraseFeelingFk: feelingFk,
        },
        where: "$phraseId = ?",
        whereArgs: [phrase.id],
      );
    });
  }

  //---------------------------------------------------------------------------------------------
  //                                      DELETE
  //---------------------------------------------------------------------------------------------

  Future<int> deletePhrase({required int id}) async {
    final db = await database;

    return db.transaction((txn) async {
      final deletedRows = await txn.delete(
        phrasesTableName,
        where: "$phraseId = ?",
        whereArgs: [id],
      );

      if (deletedRows > 0) {
        await txn.rawUpdate(
          decrementAmountPhrasesQuery,
          [1],
        );
      }

      return deletedRows;
    });
  }

  //---------------------------------------------------------------------------------------------
  //                                      DB HELPER
  //---------------------------------------------------------------------------------------------

  List<Phrase> _phrases({required List<Map<String, Object?>> data}) {
    return data.map(
      (e) => Phrase(
        id: e[phraseId] as int, 
        phrase: e[phraseText] as String, 
        source: e[phraseSource] as String, 
        feeling: e[feelingName] as String, 
        isFavorite: (e[phraseIsFavorite] as int) == 1,
      ),
    ).toList();
  }

  Future<int> _getFeelingFK({required Transaction txn, required Phrase phrase}) async {
    final feelingRows = await txn.query(
      feelingsTableName,
      columns: [feelingId],
      where: "$feelingName = ?",
      whereArgs: [phrase.feeling],
      limit: 1,
    );

    final id = (feelingRows.firstOrNull?[feelingId] as int?);
    if (id == null) {
      throw Exception("[ERROR]: Feeling ID not found. Pass a valid ID");
    }
    return id;
  }
}