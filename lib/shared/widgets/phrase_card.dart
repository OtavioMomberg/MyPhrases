import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/exports/phrase_card_export.dart';

class const PhraseCard({
  final double? height,
  final double? width,
  super.key,
}) extends StatefulWidget {
  @override
  State<PhraseCard> createState() => _PhraseCardState();
}

class _PhraseCardState extends State<PhraseCard> with SnackbarMixin, DialogMixin {
  final _service = PhrasesService.instance();

  @override
  Widget build(BuildContext context) {
    final backgroundColor = FeelingsSource.backgroundColor(
    feeling: _service.phrase.feeling);

    final fontColor = FeelingsSource.fontColor(
    feeling: _service.phrase.feeling);

    return Material(
      borderRadius: AppThemes.stdBorderRadius,
      color: backgroundColor,
      elevation: 5,
      shadowColor: backgroundColor,
      child: Container(
        height: widget.height,
        width: widget.width,
        padding: AppThemes.stdPadding,
        child: Column(
          spacing: 12,
          mainAxisAlignment: .center,
          children: [   
            Text(
              _service.phrase.phrase,
              textAlign: .center,
              style: TextStyle(
                color: fontColor,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
            Text(
              _service.phrase.source,
              textAlign: .center,
              style: TextStyle(
                color: fontColor,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            FavoriteButton(
              backgroundColor: fontColor, 
              fontColor: backgroundColor, 
              phrase: _service.phrase,
              update: () async {
                if (_service.currentPhraseID == 0) { return; }
                await _service.updateFavorite();
                if(!mounted) { return; }
                setState((){});
              },
            ),
            Row(
              children: [
                Expanded(
                  child: Button(
                    label: "Editar",
                    icon: Icons.edit,
                    onPressed: _update,
                    backgroundColor: backgroundColor,
                    foregroundColor: fontColor,
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Button(
                    label: "Excluir",
                    icon: Icons.delete,
                    onPressed: _delete,
                    backgroundColor: backgroundColor,
                    foregroundColor: fontColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _update() {
    if (_service.currentPhraseID == 0) { return; }
    Navigator.push(
      context,
      AppRoutes.navigate(
        screen: UpdatePhraseScreen(service: _service),
      ),
    ).then((_) {
      if(!mounted) { return; }
      setState(() {});
    });
  }

  Future<void> _delete() async {
    if (_service.currentPhraseID == 0) { return; }
    final response = await confirmDialog(
      context: context, 
      title: "Confirmar", 
      content: "\nDeseja apagar essa frase?\n"
    ) ?? false;

    if (response) {
      final result = await _service.deletePhrase();
      
      if(!mounted) { return; }
      setState(() {});
      if (result == 0) {
        return snackbar(
          context: context, 
          text: "Erro ao apagar frase :(",
        );
      }
      snackbar(context: context, text: "Frase apagada :)");
    }
  }
}