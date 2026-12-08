import 'package:material_ui/material_ui.dart';
import 'package:swap_navigation/swap_navigation.dart';
import 'package:favorite_phrases/core/exports/home_export.dart';

class const HomeScreen({super.key}) extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = PhrasesService.instance();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (_service.currentPhraseID == 0) { return; }
      await _service.sortPhrase();
      if (!mounted) { return; }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: SwapNavigation(
        screens: Screens(
          upScreen: AddPhraseScreen(service: _service),
          rightScreen: const HomeScreen(),
          leftScreen: FavoritePhrasesScreen(service: _service),
          bottomScreen: FilterFeelingsScreen(service: _service),
        ),
        navTypes: const DirectionsNavType(
          right: .pushReplacement,
        ),
        customChild: FormattedContainer(
          useSafeArea: true,
          child: Center(
            child: PhraseCard(
              height: size.height * .6, 
              width: size.width * .8,
            ),
          ),
        ),
      ),
    );
  }
}