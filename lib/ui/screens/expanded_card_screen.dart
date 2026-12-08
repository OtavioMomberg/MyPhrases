import 'package:favorite_phrases/shared/widgets/formatted_container.dart';
import 'package:favorite_phrases/shared/widgets/phrase_card.dart';
import 'package:material_ui/material_ui.dart';

class const ExpandedCardScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      appBar: AppBar(),
      body: FormattedContainer(
        useSafeArea: true,
        child: Center(
          child: PhraseCard(
            height: size.height * .7,
            width: size.width * .85,
          ),
        ),
      ),
    );
  }
}