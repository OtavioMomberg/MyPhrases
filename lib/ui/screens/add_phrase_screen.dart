import 'package:favorite_phrases/core/constants/themes/app_colors.dart';
import 'package:favorite_phrases/core/exports/export_to_db.dart';
import 'package:favorite_phrases/services/phrases_service.dart';
import 'package:favorite_phrases/shared/widgets/button.dart';
import 'package:favorite_phrases/shared/widgets/formatted_container.dart';
import 'package:favorite_phrases/ui/widgets/expansible_widget.dart';
import 'package:favorite_phrases/ui/widgets/text_input.dart';
import 'package:material_ui/material_ui.dart';

class const AddPhraseScreen({
  required final PhrasesService service,
  super.key,
}) extends StatefulWidget {
  @override
  State<AddPhraseScreen> createState() => _AddPhraseScreenState();
}

class _AddPhraseScreenState extends State<AddPhraseScreen> {
  final phraseController = TextEditingController();
  final sourceController = TextEditingController();
  final feelingController = ExpansibleController();

  @override
  void initState() {
    super.initState();
    widget.service.resetFeeling();
  }

  @override
  void dispose() {
    phraseController.dispose();
    sourceController.dispose();
    feelingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FormattedContainer(
        useSafeArea: true,
        child: SingleChildScrollView(
          child: Column(
            spacing: 10,
            children: [
              const Text(
                "Adicionar Frase",
                style: TextStyle(
                  color: AppColors.darkGrey,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 10),
              TextInput(
                label: "Insira uma frase",
                controller: phraseController,
              ),
              TextInput(
                label: "Insira a fonte da frase",
                controller: sourceController,
              ),
              ExpansibleWidget(
                controller: feelingController,
                service: widget.service,
              ),
              const SizedBox(height: 20),
              Button(
                label: "Add", 
                icon: Icons.add, 
                onPressed: _add, 
                backgroundColor: AppColors.darkGrey, 
                foregroundColor: AppColors.background3,
                height: 60
              ),
            ],
          ),
        ),
      ),
    );
  }
  Future<void> _add() async {
    if(phraseController.text == "" || sourceController.text == "" || widget.service.feeling.feeling == defaultFeelingText) {
      return;
    }
    final phrase = Phrase(
      id: 1, 
      phrase: phraseController.text, 
      source: sourceController.text, 
      feeling: widget.service.feeling.feeling, 
      isFavorite: false
    );

    await widget.service.addPhrase(phrase: phrase);
    
    if(!mounted) { return; }
    Navigator.pop(context);
  }
}