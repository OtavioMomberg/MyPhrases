import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/exports/add_phrase_export.dart';

class const UpdatePhraseScreen({
  required final PhrasesService service,
  super.key,
}) extends StatefulWidget {
  @override
  State<UpdatePhraseScreen> createState() => _AddPhraseScreenState();
}

class _AddPhraseScreenState extends State<UpdatePhraseScreen> with SnackbarMixin, DialogMixin {
  final phraseController = TextEditingController();
  final sourceController = TextEditingController();
  final feelingController = ExpansibleController();

  @override
  void initState() {
    super.initState();
    _recoverPhraseInfo();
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
                style: TextStyle(color: AppColors.darkGrey, fontSize: 20),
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

  void _recoverPhraseInfo() {
    final feel = widget.service.feelings.firstWhere(
      (e) => e.name == widget.service.phrase.feeling,
    );

    widget.service.chooseFeeling(feel: feel);
    phraseController.text = widget.service.phrase.phrase;
    sourceController.text = widget.service.phrase.source;
  }

  Future<void> _update() async {
    if (!_checkFieldsEmpty()) {
      return errorDialog(
        context: context, 
        title: "⚠️ Erro ⚠️", 
        content: "\nCampos não preenchidos :o\n",
      );
    }

    widget.service.updatePhraseInMemory(
      newPhrase: Phrase(
        id: widget.service.phrase.id,
        phrase: phraseController.text,
        source: sourceController.text,
        feeling: widget.service.feeling.name,
        isFavorite: widget.service.phrase.isFavorite,
      ),
    );
    final result = await widget.service.updatePhrase();

    if (!mounted) { return; }
    if (result > 0) {      
      snackbar(context: context, text: "Frase atualizada! ;)");
      return Navigator.pop(context);
    }
    snackbar(context: context, text: "Erro ao atualizar frase :(");
  }

  bool _checkFieldsEmpty() {
    if (phraseController.text == "") { return false; }
    if (sourceController.text == "") { return false; }
    if (widget.service.feeling.name == defaultFeelingText) { return false; }
    return true;
  }
}