import 'package:favorite_phrases/data/database/database.dart';
import 'package:favorite_phrases/data/models/phrase.dart';

final class PhrasesService {
  final db = AppDatabase.instance();

  int _currentPhraseID = 0;
  int get currentPhraseID => _currentPhraseID;

  Phrase _phrase = .empty();
  Phrase get phrase => _phrase;

  Future<void> sortPhrase() async {
    _phrase = await db.selectRandomPhrase(id: _currentPhraseID);
    _currentPhraseID = _phrase.id;
  }
}