import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/services/phrases_service.dart';
import 'package:favorite_phrases/ui/widgets/expansible_body.dart';
import 'package:favorite_phrases/ui/widgets/expansible_header.dart';

class const ExpansibleWidget({
  required final ExpansibleController controller,
  required final PhrasesService service,
  super.key
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Expansible(
      controller: controller,
      headerBuilder: (context, _) => 
        ExpansibleHeader(controller: controller, service: service),
      bodyBuilder: (context, _) => 
        ExpansibleBody(controller: controller, service: service),
    );
  }
}