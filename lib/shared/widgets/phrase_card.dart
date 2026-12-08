import 'package:favorite_phrases/core/constants/routes/app_routes.dart';
import 'package:favorite_phrases/ui/screens/update_phrase_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:custom_feedback/custom_feedback.dart';
import 'package:favorite_phrases/core/exports/phrase_card_export.dart';

class const PhraseCard({
  final double? height,
  final double? width,
  super.key,
}) extends StatefulWidget {
  @override
  State<PhraseCard> createState() => _PhraseCardState();
}

class _PhraseCardState extends State<PhraseCard> {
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
    final response = await CustomFeedback.confirmDialog(
      context: context,
      title: "Confirmar",
      content: "\nDeseja apagar essa frase?\n",
      yesText: "Sim",
      noText: "Não",
      backgroundColor: AppColors.background3,
      fontColor: AppColors.darkGrey,
      buttonColor: AppColors.darkGrey,
      buttonFontColor: AppColors.background3,
    ) ?? false;

    if (response) {
      final result = await _service.deletePhrase(id: _service.phrase.id);
      
      if(!mounted) { return; }
      if (result == 0) {
        CustomFeedback.responseSnackbar(
          context: context,
          content: "Erro ao apagar frase :(",
          backgroundColor: AppColors.darkGrey,
          txtColor: AppColors.background3,
          duration: const Duration(milliseconds: 1500),
          padding: const .symmetric(horizontal: 10, vertical: 20)
        );
      }
      setState(() {});
      CustomFeedback.responseSnackbar(
        context: context,
        content: "Frase apagada :)",
        backgroundColor: AppColors.darkGrey,
        txtColor: AppColors.background3,
        duration: const Duration(milliseconds: 1500),
        padding: const .symmetric(horizontal: 10, vertical: 20)
      );
    }
  }
}