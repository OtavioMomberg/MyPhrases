import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/ui/widgets/favorite_button.dart';
import 'package:favorite_phrases/services/phrases_service.dart';
import 'package:favorite_phrases/core/constants/themes/app_themes.dart';
import 'package:favorite_phrases/data/database/feelings_source.dart';
import 'package:favorite_phrases/shared/widgets/button.dart';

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
              spacing: 5,
              children: [
                Expanded(
                  child: Button(
                    label: "Editar",
                    icon: Icons.edit,
                    onPressed: (){},
                    backgroundColor: backgroundColor,
                    foregroundColor: fontColor,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Button(
                    label: "Excluir",
                    icon: Icons.delete,
                    onPressed: (){},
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
}