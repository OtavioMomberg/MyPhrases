import 'package:material_ui/material_ui.dart';
import 'package:swap_navigation/swap_navigation.dart';
import 'package:favorite_phrases/core/exports/home_export.dart';

class const HomeScreen({super.key}) extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Screen _screens;
  final _service = PhrasesService();

  @override
  void initState() {
    super.initState();

    _screens = const Screen(
      upScreen: AddPhraseScreen(),
      rightScreen: HomeScreen(),
      bottomScreen: FilterFeelingsScreen(),
      leftScreen: FavoritePhrasesScreen(),
    );

    WidgetsBinding.instance.addPostFrameCallback(
      (_) async => await _service.sortPhrase(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: SwapNavigation(
        screens: _screens,
        navTypes: const DirectionsNavType(
          right: .pushReplacement,
        ),
        customChild: FormattedContainer(
          useSafeArea: true,
          child: Center(
            child: PhraseCard(
              height: size.height * .5,
              width: size.width * .8,
              phrase: _service.phrase,
              onFavorite: () async {},
              onEdit: () async {},
              onDelete: () async {},
            ),
          ),
        ),
      ),
    );
  }
}