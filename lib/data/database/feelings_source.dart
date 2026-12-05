import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/constants/themes/app_colors.dart';
import 'package:favorite_phrases/data/models/feeling.dart';


final class const FeelingsSource._() {
  // Feelings
  static const neutral = "Neutro";
  static const love = "Amor";
  static const happiness = "Felicidade";
  static const calm = "Calma";
  static const longing = "Saudade";
  static const sadness = "Tristeza";

  // Default feelings
  static const List<Feeling> defaultFeelings = [
    Feeling(id: 1, feeling: neutral),
    Feeling(id: 2, feeling: love),
    Feeling(id: 3, feeling: happiness),
    Feeling(id: 4, feeling: calm),
    Feeling(id: 5, feeling: longing),
    Feeling(id: 6, feeling: sadness),
  ];

  // Background Card colors
  static Color backgroundColor({required String feeling}) {
    return switch (feeling) {
      love => AppColors.amor,
      happiness => AppColors.felicidade,
      calm => AppColors.calma,
      longing => AppColors.saudade,
      sadness => AppColors.tristeza,
      _ => AppColors.neutro,
    };
  }

  // Font colors
  static Color fontColor({required String feeling}) {
    return switch (feeling) {
      love => AppColors.amorFont,
      happiness => AppColors.felicidadeFont,
      calm => AppColors.calmaFont,
      longing => AppColors.saudadeFont,
      sadness => AppColors.tristezaFont,
      _ => AppColors.neutroFont,
    };
  }
}