import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/constants/themes/app_colors.dart';
import 'package:favorite_phrases/core/constants/themes/app_themes.dart';
import 'package:favorite_phrases/data/models/phrase.dart';

class const FavoriteButton({
  required final Color backgroundColor,
  required final Color fontColor,
  required final Phrase phrase,
  required final VoidCallback update,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: update, 
        child: Container(
          padding: AppThemes.stdPadding,
          decoration: const ShapeDecoration(
            shape: CircleBorder(),
          ),
          child: Center(
            child: Icon(
              phrase.isFavorite 
                ? Icons.favorite : Icons.favorite_border,
              color: phrase.isFavorite 
                ? AppColors.pink : fontColor,
            ),
          ),
        ),
      ),
    );
  }
}