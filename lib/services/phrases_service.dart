import 'package:favorite_phrases/data/database/database.dart';
import 'package:favorite_phrases/data/models/feeling.dart';
import 'package:favorite_phrases/data/models/phrase.dart';

const defaultFeelingText = "Selecione um Sentimento";

final class PhrasesService._() {
  static final _instance = PhrasesService._();
  factory instance() => _instance;

  final db = AppDatabase.instance();

  int _currentPhraseID = 0;
  int get currentPhraseID => _currentPhraseID;

  Phrase _phrase = .empty();
  Phrase get phrase => _phrase;

  final _favoritePhrases = <Phrase>[];
  List<Phrase> get favoritePhrases => _favoritePhrases;

  final _phrasesByFeeling = <Phrase>[];
  List<Phrase> get phrasesByFeeling => _phrasesByFeeling;

  Feeling _feeling = .empty();
  Feeling get feeling => _feeling;

  final _feelings = <Feeling>[];
  List<Feeling> get feelings => .unmodifiable(_feelings);


  void resetFeeling() => _feeling = .empty();

  Future<void> getFeelings() async {
    _feelings.addAll(await db.selectFeelings());
  }

  void chooseFeeling({required Feeling feel}) =>
    _feeling = feel;

  Future<void> sortPhrase() async {
    _phrase = await db.selectRandomPhrase(id: _currentPhraseID);
    _currentPhraseID = _phrase.id;
  }

  void updatePhraseInMemory({required Phrase newPhrase}) =>
    _phrase = newPhrase;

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

  Future<int> updatePhrase({required Phrase phrase}) async =>
    await db.updatePhrase(phrase: phrase);

  Future<int> addPhrase({required Phrase phrase}) async =>
    await db.insertPhrase(phrase: phrase);

  Future<int> deletePhrase({required int id}) async {
    final response = await db.deletePhrase(id: id);
    if (response > 0) {
      await sortPhrase();
    }
    return response;
  }

  Future<void> selectFavoritePhrases() async {
    _favoritePhrases.clear();
    _favoritePhrases.addAll(await db.selectFavoritePhrases()); 
  }

  Future<void> selectPhrasesByFeeling({required String feeling}) async {
    _phrasesByFeeling.clear();
    _phrasesByFeeling.addAll(await db.selectPhrasesByFeeling(feeling: feeling));
  }
}