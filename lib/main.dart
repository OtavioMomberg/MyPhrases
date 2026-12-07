import 'package:favorite_phrases/services/phrases_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:favorite_phrases/core/constants/themes/app_themes.dart';
import 'package:favorite_phrases/ui/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    .portraitUp,
    .portraitDown,
  ]);

  await PhrasesService.instance().sortPhrase();

  PhrasesService.instance().getFeelings();

  runApp(const MyPhrases());
}

class const MyPhrases({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MyPhrases",
      debugShowCheckedModeBanner: false,
      theme: AppThemes.themeData,
      home: const HomeScreen(),
    );
  }
}