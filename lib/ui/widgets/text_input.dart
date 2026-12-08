import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/constants/themes/app_colors.dart';
import 'package:favorite_phrases/core/constants/themes/app_themes.dart';

class const TextInput({
  required final TextEditingController controller,
  required final String label,
  required final bool expands,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: AppColors.darkGrey,
      style: TextStyle(
        color: AppColors.neutroFont.withValues(alpha: 0.8)
      ),
      expands: expands,
      minLines: expands ? null : 1,
      maxLines: expands ? null : 3,
      textAlignVertical: .top,
      textCapitalization: .sentences,
      decoration: InputDecoration(
        hint: Text(
          label,
          style: TextStyle(
            color: AppColors.neutroFont.withValues(alpha: 0.8),
          ),
        ),
        border: AppThemes.outlineInputBorder,
        enabledBorder: AppThemes.outlineInputBorder,
        focusedBorder: AppThemes.outlineInputBorder,
        filled: true,
        fillColor: AppColors.background3,
      ),
      onTapOutside: (_) {
        FocusScope.of(context).unfocus();
      },
    );
  }
}