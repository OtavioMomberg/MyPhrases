import 'package:favorite_phrases/data/database/database.dart';
import 'package:favorite_phrases/data/models/phrase.dart';

final class PhrasesService._() {
  static final _instance = PhrasesService._();
  factory instance() => _instance;

  final db = AppDatabase.instance();

  int _currentPhraseID = 0;
  int get currentPhraseID => _currentPhraseID;

  Phrase _phrase = .empty();
  Phrase get phrase => _phrase;

  Future<void> sortPhrase() async {
    _phrase = await db.selectRandomPhrase(id: _currentPhraseID);
    _currentPhraseID = _phrase.id;
  }

  Future<void> updateFavorite() async {
    _phrase = Phrase(
      id: _phrase.id, 
      phrase: _phrase.phrase, 
      source: _phrase.source, 
      feeling: _phrase.feeling, 
      isFavorite: !_phrase.isFavorite
    );
    await db.updatePhrase(phrase: phrase);
  }
}