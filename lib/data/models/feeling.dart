import 'package:favorite_phrases/services/phrases_service.dart';

final class const Feeling({
  required final int id, 
  required final String feeling,
}) {
  factory empty() => Feeling(
    id: 1, 
    feeling: defaultFeelingText,
  );
}