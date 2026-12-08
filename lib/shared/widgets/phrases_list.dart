import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/exports/phrases_list_export.dart';

typedef OnTap = void Function({required Phrase newPhrase});

class const PhrasesList({
  required final List<Phrase> itens,
  required final OnTap onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        separatorBuilder: (_, _) => const SizedBox(height: 5),
        itemCount: itens.isEmpty ? 1 : itens.length,
        itemBuilder: (context, index) {
          if (itens.isEmpty) {
            return Material(
              borderRadius: AppThemes.stdBorderRadius,
              color: AppColors.background3,
              child: ListTile(
                shape: const RoundedRectangleBorder(
                  borderRadius: AppThemes.stdBorderRadius,
                ),
                title: const Text("\nNenhuma frase encontrada :(\n"),
              ),
            );
          }
          return Tile(
            phrase: itens[index],
            onTap: onTap,
          );
        },
      ),
    );
  }
}

class const Tile({
  required final Phrase phrase,
  final void Function({required Phrase newPhrase})? onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: AppThemes.stdBorderRadius,
      color: FeelingsSource.backgroundColor(feeling: phrase.feeling),
      child: ListTile(
        onTap: () {
          if (onTap == null) { return; }
          onTap!(newPhrase: phrase);
          Navigator.push(
            context,
            AppRoutes.navigate(screen: const ExpandedCardScreen()),
          );
        },
        shape: const RoundedRectangleBorder(
          borderRadius: AppThemes.stdBorderRadius,
        ),
        title: Text(
          "\n${phrase.phrase}\n",
          style: TextStyle(
            color: FeelingsSource.fontColor(feeling: phrase.feeling),
          ),
          overflow: .ellipsis,
        ),
      ),
    );
  }
}
