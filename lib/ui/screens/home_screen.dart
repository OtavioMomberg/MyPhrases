import 'package:material_ui/material_ui.dart';
import 'package:swap_navigation/swap_navigation.dart';
import 'package:favorite_phrases/core/exports/home_export.dart';

class const HomeScreen({super.key}) extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with DialogMixin {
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
        screens: const Screens(
          upScreen: AddPhraseScreen(),
          rightScreen: HomeScreen(),
          leftScreen: FavoritePhrasesScreen(),
          bottomScreen: FilterFeelingsScreen(),
        ),
        navTypes: const DirectionsNavType(
          right: .pushReplacement,
        ),
        customChild: FormattedContainer(
          useSafeArea: true,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: .center,
                children: [
                  const Text(
                    "Adicionar Frase",
                    style: TextStyle(
                      color: AppColors.darkGrey, 
                      fontSize: 20,
                    ),
                  ),
                  IconButton(
                    onPressed: () => helpDialog(context: context), 
                    icon: const Icon(Icons.help)
                  ),
                ],
              ),
              const Spacer(),
              PhraseCard(
                height: size.height * .6, 
                width: size.width * .8,
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}