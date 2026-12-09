import 'package:favorite_phrases/data/database/feelings_source.dart';

final class const Phrase({
  required final int id,
  required final String phrase,
  required final String source,
  required final String feeling,
  required final bool isFavorite,
}) {
  factory empty() => const Phrase(
    id: 0, 
    phrase: "Sem Frases Salvas :(", 
    source: "", 
    feeling: FeelingsSource.neutral, 
    isFavorite: false,
  );
}