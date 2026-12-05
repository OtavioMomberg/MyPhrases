import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/constants/themes/app_colors.dart';
import 'package:favorite_phrases/core/constants/themes/app_themes.dart';
import 'package:favorite_phrases/data/database/feelings_source.dart';
import 'package:favorite_phrases/data/models/phrase.dart';
import 'package:favorite_phrases/shared/widgets/button.dart';

class const PhraseCard({
  required final Phrase phrase,
  required final VoidCallback onFavorite,
  required final VoidCallback onEdit,
  required final VoidCallback onDelete,
  final double? height,
  final double? width,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final backgroundColor =
      FeelingsSource.backgroundColor(feeling: phrase.feeling);
    final fontColor =
      FeelingsSource.fontColor(feeling: phrase.feeling);

    return Material(
      borderRadius: AppThemes.stdBorderRadius,
      color: backgroundColor,
      elevation: 5,
      shadowColor: backgroundColor,
      child: Container(
        height: height,
        width: width,
        padding: AppThemes.stdPadding,
        child: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          children: [
            const Spacer(),     
            // Phrase
            Text(
              phrase.phrase,
              textAlign: .center,
              style: TextStyle(
                color: fontColor,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
      
            const SizedBox(height: 12),
      
            // Source
            Text(
              phrase.source,
              textAlign: .center,
              style: TextStyle(
                color: fontColor,
                fontSize: 14,
              ),
            ),

            const Spacer(),

            Material(
              color: fontColor,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onFavorite,
                child: Container(
                  padding: AppThemes.stdPadding,
                  decoration: const ShapeDecoration(
                    shape: CircleBorder(),
                  ),
                  child: Center(
                    child: Icon(
                      phrase.isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                      color: phrase.isFavorite
                        ? Colors.pinkAccent
                        : AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
      
            const SizedBox(height: 12),
      
            // Actions
            Row(
              spacing: 5,
              children: [
                Expanded(
                  child: Button(
                    label: "Editar",
                    icon: Icons.edit,
                    onPressed: onEdit,
                    backgroundColor: backgroundColor,
                    foregroundColor: fontColor,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Button(
                    label: "Excluir",
                    icon: Icons.delete,
                    onPressed: onDelete,
                    backgroundColor: backgroundColor,
                    foregroundColor: fontColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}