import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/exports/add_phrase_export.dart';

class const AddPhraseScreen({super.key}) extends StatefulWidget {
  @override
  State<AddPhraseScreen> createState() => _AddPhraseScreenState();
}

class _AddPhraseScreenState extends State<AddPhraseScreen> with SnackbarMixin, DialogMixin {
  final _service = PhrasesService.instance();
  final phraseController = TextEditingController();
  final sourceController = TextEditingController();
  final feelingController = ExpansibleController();

  @override
  void initState() {
    super.initState();
    _service.resetFeeling();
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
                service: _service,
              ),
              const SizedBox(height: 20),
              Button(
                label: "Add",
                icon: Icons.add,
                onPressed: _add,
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

  Future<void> _add() async {
    if (!_checkFieldsEmpty()) {
      return errorDialog(
        context: context, 
        title: "⚠️ Erro ⚠️", 
        content: "\nCampos não preenchidos :o\n",
      );
    }

    final result = await _service.addPhrase(
      phrase: Phrase(
        id: 1,
        phrase: phraseController.text,
        source: sourceController.text,
        feeling: _service.feeling.name,
        isFavorite: false,
      ),
    );

    if (!mounted) { return; }
    if (result > 0) {
      snackbar(context: context, text: "Frase adicionada! ;)");
      return Navigator.pop(context);
    }
    snackbar(context: context, text: "Erro ao adicionar frase :(");
  }

  bool _checkFieldsEmpty() {
    if (phraseController.text == "") { return false; }
    if (sourceController.text == "") { return false; }
    if (_service.feeling.name == defaultFeelingText) { return false; }
    return true;
  }
}