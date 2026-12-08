import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/exports/favorite_phrases_screen_export.dart';

class const FavoritePhrasesScreen({
  required final PhrasesService service,
  super.key,
}) extends StatefulWidget {
  @override
  State<FavoritePhrasesScreen> createState() => _FavoritePhrasesScreenState();
}

class _FavoritePhrasesScreenState extends State<FavoritePhrasesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _selectFavoritePhrases();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FormattedContainer(
        useSafeArea: true,
        child: Column(
          children: [
            const Text(
              "Frases Favotitas <3",
              style: TextStyle(
                color: AppColors.darkGrey,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            PhrasesList(
              itens: widget.service.favoritePhrases, 
              onTap: widget.service.updatePhraseInMemory,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectFavoritePhrases() async {
    await widget.service.selectFavoritePhrases();
    if(!mounted) { return; }
    setState(() {});
  }
}