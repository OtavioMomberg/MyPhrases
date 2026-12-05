import 'package:favorite_phrases/shared/widgets/formatted_container.dart';
import 'package:material_ui/material_ui.dart';

class const FavoritePhrasesScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FormattedContainer(
        useSafeArea: true,
      ),
    );
  }
}