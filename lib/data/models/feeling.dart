const defaultFeelingText = "Selecione um Sentimento";

final class const Feeling({
  required final int id, 
  required final String name,
}) {
  factory empty() => const Feeling(
    id: 0, 
    name: defaultFeelingText,
  );
}
