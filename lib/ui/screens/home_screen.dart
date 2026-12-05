import 'package:favorite_phrases/core/exports/export_to_db.dart';
import 'package:favorite_phrases/shared/widgets/phrase_card.dart';
import 'package:favorite_phrases/ui/screens/add_phrase_screen.dart';
import 'package:favorite_phrases/ui/screens/favorite_phrases_scree.dart';
import 'package:favorite_phrases/ui/screens/filter_feelings_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:swap_navigation/swap_navigation.dart';
import 'package:favorite_phrases/shared/widgets/formatted_container.dart';

class const HomeScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: SwapNavigation(
        screens: const Screen(
          upScreen: AddPhraseScreen(),
          rightScreen: HomeScreen(),
          bottomScreen: FilterFeelingsScreen(),
          leftScreen: FavoritePhrasesScreen(),
        ),
        navTypes: const DirectionsNavType(
          right: .pushReplacement,
        ),
        customChild: FormattedContainer(
          useSafeArea: true,
          child: Column(
            mainAxisAlignment: .center,
            children: [
              PhraseCard(
                height: 500,
                width: 300,
                phrase: Phrase(id: 1, phrase: "Só sei que nada sei", source: "Fonte", feeling: "Neutro", isFavorite: false), 
                onFavorite: () {}, 
                onEdit: () {}, 
                onDelete: () {}
              )
            ],
          ),
        ),
      )
    );
  }
}