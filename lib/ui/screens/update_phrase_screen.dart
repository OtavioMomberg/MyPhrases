import 'package:material_ui/material_ui.dart';
import 'package:custom_feedback/custom_feedback.dart';
import 'package:favorite_phrases/core/exports/add_phrase_export.dart';

class const UpdatePhraseScreen({
  required final PhrasesService service,
  super.key,
}) extends StatefulWidget {
  @override
  State<UpdatePhraseScreen> createState() => _AddPhraseScreenState();
}

class _AddPhraseScreenState extends State<UpdatePhraseScreen> {
  final phraseController = TextEditingController();
  final sourceController = TextEditingController();
  final feelingController = ExpansibleController();

  @override
  void initState() {
    super.initState();

    final feel = widget.service.feelings.firstWhere(
      (e) => e.feeling == widget.service.phrase.feeling);

    widget.service.chooseFeeling(feel: feel);
    phraseController.text = widget.service.phrase.phrase;
    sourceController.text = widget.service.phrase.source;
    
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
                "Atualizar Frase",
                style: TextStyle(
                  color: AppColors.darkGrey,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: TextInput(
                  label: "Insira uma frase",
                  controller: phraseController,
                  expands: true,
                ),
              ),
              TextInput(
                label: "Insira a fonte da frase",
                controller: sourceController,
                expands: false,
              ),
              ExpansibleWidget(
                controller: feelingController,
                service: widget.service,
              ),
              const SizedBox(height: 20),
              Button(
                label: "Atualizar", 
                icon: Icons.update, 
                onPressed: _update, 
                backgroundColor: AppColors.darkGrey, 
                foregroundColor: AppColors.background3,
                height: 60,
              ),
            ],
          ),
        ),
      ),
    );
  }
  Future<void> _update() async {
    if(!_checkFieldsEmpty()) {
      CustomFeedback.errorDialog(
        context: context,
        title: "⚠️ Erro ⚠️",
        content: "\nCampos não preenchidos :o\n",
        backgroundColor: AppColors.background3,
        fontColor: AppColors.darkGrey,
        closeTime: const Duration(milliseconds: 1500),
      );
      return;
    }
    final phrase = Phrase(
      id: widget.service.phrase.id, 
      phrase: phraseController.text, 
      source: sourceController.text, 
      feeling: widget.service.feeling.feeling, 
      isFavorite: widget.service.phrase.isFavorite,
    );

    final result = await widget.service.updatePhrase(phrase: phrase);
    
    if(!mounted) { return; }
    if(result > 0) {
      widget.service.updatePhraseInMemory(newPhrase: phrase);
      
      CustomFeedback.responseSnackbar(
        context: context,
        content: "Frase atualizada! ;)",
        backgroundColor: AppColors.darkGrey,
        txtColor: AppColors.background3,
        duration: const Duration(milliseconds: 1500),
        padding: const .symmetric(horizontal: 10, vertical: 20)
      ); 
      Navigator.pop(context);
      return;
    }
    CustomFeedback.responseSnackbar(
      context: context,
      content: "Erro ao atualizar frase :(",
      backgroundColor: AppColors.darkGrey,
      txtColor: AppColors.background3,
      duration: const Duration(milliseconds: 1500),
      padding: const .symmetric(horizontal: 10, vertical: 20)
    );   
  }

  bool _checkFieldsEmpty() {
    if (phraseController.text == "") { return false; }
    if (sourceController.text == "") { return false; }
    if (widget.service.feeling.feeling == defaultFeelingText) { return false; }
    return true;
  }
}