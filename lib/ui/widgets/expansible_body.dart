import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/constants/themes/app_colors.dart';
import 'package:favorite_phrases/core/constants/themes/app_themes.dart';
import 'package:favorite_phrases/services/phrases_service.dart';

class const ExpansibleBody({
  required final ExpansibleController controller,
  required final PhrasesService service,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const .only(top: 5),
      height: 250,
      decoration: BoxDecoration(
        borderRadius: AppThemes.stdBorderRadius,
        border: .all(color: AppColors.background3),
        color: AppColors.background2,
      ),
      child: ListView.builder(
        itemCount: service.feelings.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const .all(5),
            child: Material(
              color: AppColors.background3,
              borderRadius: AppThemes.stdBorderRadius,
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: AppThemes.stdBorderRadius,
                ),
                onTap: () {
                  service.chooseFeeling(feel: service.feelings[index]);
                  controller.collapse();
                },
                title: Center(
                  child: Text(
                    service.feelings[index].feeling,
                    style: const TextStyle(
                      color: AppColors.darkGrey,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}