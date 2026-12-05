import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    .portraitUp,
    .portraitDown,
  ]);

  runApp(const MyPhrases());
}

class const MyPhrases({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MyPhrases",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: Colors.deepPurple
        ),
      ),
      home: const SizedBox(),
    );
  }
}