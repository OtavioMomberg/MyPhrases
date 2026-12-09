import 'package:custom_feedback/custom_feedback.dart';
import 'package:favorite_phrases/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

mixin DialogMixin {
  void errorDialog({
    required BuildContext context, 
    required String title,
    required String content,
  }) {
    CustomFeedback.errorDialog(
      context: context,
      title: title,
      content: content,
      backgroundColor: AppColors.background3,
      fontColor: AppColors.darkGrey,
      closeTime: const Duration(milliseconds: 1500),
    );
  }

  Future<bool?> confirmDialog({
    required BuildContext context, 
    required String title,
    required String content,
  }) async {
    return CustomFeedback.confirmDialog(
      context: context,
      title: "Confirmar",
      content: "\nDeseja apagar essa frase?\n",
      yesText: "Sim",
      noText: "Não",
      backgroundColor: AppColors.background3,
      fontColor: AppColors.darkGrey,
      buttonColor: AppColors.darkGrey,
      buttonFontColor: AppColors.background3,
    );
  }

  void helpDialog({required BuildContext context}) {
    CustomFeedback.rawDialog(
      context: context,
      title: const Text("Ajuda"),
      closeIcon: true,
      iconColor: AppColors.darkGrey,
      content: Text(
        "\nMovimentos Disponíveis:\n\n"
        "Cima 👆 - Add\n"
        "Direita 👉 - Principal\n"
        "Baixo 👇 - Filtrar\n"
        "Esquerda 👈 - Favoritos\n\n"
        "Cada movimento leva a uma tela.\n"
      ),
      backgroundColor: AppColors.background3,
    );
  }
}