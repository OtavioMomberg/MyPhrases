import 'package:favorite_phrases/data/database/database.dart';
import 'package:favorite_phrases/data/models/feeling.dart';
import 'package:favorite_phrases/data/models/phrase.dart';

final class PhrasesService._() {
  //---------------------------------------------------------------------------------------------
  //                                      SINGLETON INSTANCE
  //---------------------------------------------------------------------------------------------
  static final _instance = PhrasesService._();
  factory instance() => _instance;

  //---------------------------------------------------------------------------------------------
  //                                      DATABASE INSTANCE
  //---------------------------------------------------------------------------------------------
  final _db = AppDatabase.instance();

  //---------------------------------------------------------------------------------------------
  //                                      PRIVATE VARIABLES AND GETTERS
  //---------------------------------------------------------------------------------------------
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

  //---------------------------------------------------------------------------------------------
  //                                      METHODS
  //---------------------------------------------------------------------------------------------
  void resetFeeling() => _feeling = .empty();

  void chooseFeeling({required Feeling feel}) => _feeling = feel;

  Future<void> selectFeelings() async =>
    _feelings.addAll(await _db.selectFeelings());

  Future<int> addPhrase({required Phrase phrase}) async =>
    await _db.insertPhrase(phrase: phrase);

  Future<void> sortPhrase() async {
    _phrase = await _db.selectRandomPhrase(id: _currentPhraseID);
    _currentPhraseID = _phrase.id;
  }

  Future<void> selectFavoritePhrases() async {
    _favoritePhrases.clear();
    _favoritePhrases.addAll(await _db.selectFavoritePhrases());
  }

  Future<void> selectPhrasesByFeeling() async {
    _phrasesByFeeling.clear();
    _phrasesByFeeling.addAll(
      await _db.selectPhrasesByFeeling(feeling: _feeling.name),
    );
  }

  void updatePhraseInMemory({required Phrase newPhrase}) => 
    _phrase = newPhrase;

  Future<int> updatePhrase() async => 
    await _db.updatePhrase(phrase: _phrase);

  Future<void> updateFavorite() async {
    updatePhraseInMemory(
      newPhrase: Phrase(
        id: _phrase.id,
        phrase: _phrase.phrase,
        source: _phrase.source,
        feeling: _phrase.feeling,
        isFavorite: !_phrase.isFavorite,
      ),
    );

    await _db.updatePhrase(phrase: phrase);
  }

  Future<int> deletePhrase() async {
    final response = await _db.deletePhrase(id: _phrase.id);
    if (response > 0) { await sortPhrase(); }
    return response;
  }
}