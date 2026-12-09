import 'package:material_ui/material_ui.dart';
import 'package:custom_feedback/custom_feedback.dart';
import 'package:favorite_phrases/core/themes/app_colors.dart';

mixin SnackbarMixin {
  void snackbar({required BuildContext context, required String text}) {
    CustomFeedback.responseSnackbar(
      context: context,
      content: text,
      backgroundColor: AppColors.darkGrey,
      txtColor: AppColors.background3,
      duration: const Duration(milliseconds: 1500),
      padding: const .symmetric(horizontal: 10, vertical: 20),
    );
  }
}
