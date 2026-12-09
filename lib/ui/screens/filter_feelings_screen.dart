import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/exports/filter_screen_export.dart';

class const FilterFeelingsScreen({super.key}) extends StatefulWidget {
  @override
  State<FilterFeelingsScreen> createState() => _FilterFeelingsScreenState();
}

class _FilterFeelingsScreenState extends State<FilterFeelingsScreen> {
  final _service = PhrasesService.instance();
  final controller = ExpansibleController();
  bool isFiltered = false;

  @override
  void initState() {
    super.initState();
    _service.resetFeeling();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FormattedContainer(
        useSafeArea: true,
        child: Column(
          spacing: 20,
          children: [
            const Text(
              "Filtre frases por sentimento ;)",
              style: TextStyle(
                color: AppColors.darkGrey, 
                fontSize: 20,
              ),
            ),
            ExpansibleWidget(
              controller: controller,
              service: _service,
            ),
            Button(
              label: "Filtrar",
              icon: Icons.filter_alt,
              onPressed: _filter,
              backgroundColor: AppColors.darkGrey,
              foregroundColor: AppColors.background3,
              height: 60,
            ),
            if (isFiltered) ...[
              const SizedBox(height: 10),
              PhrasesList(
                itens: _service.phrasesByFeeling,
                onTap: _service.updatePhraseInMemory,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _filter() async {
    await _service.selectPhrasesByFeeling();
    if (!mounted) { return; }
    setState(() => isFiltered = true);
  }
}