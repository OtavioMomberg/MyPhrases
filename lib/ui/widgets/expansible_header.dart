import 'package:favorite_phrases/core/constants/themes/app_themes.dart';
import 'package:favorite_phrases/services/phrases_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:favorite_phrases/core/constants/themes/app_colors.dart';

class const ExpansibleHeader({
  required final ExpansibleController controller,
  required final PhrasesService service,
  super.key,
}) extends StatefulWidget {
  @override
  State<ExpansibleHeader> createState() => _ExpansibleHeaderState();
}

class _ExpansibleHeaderState extends State<ExpansibleHeader> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: AppThemes.stdBorderRadius,
        color: AppColors.background3,
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Padding(
            padding: const .only(left: 10),
            child: Text(
              widget.service.feeling.feeling,
              style: TextStyle(
                color: AppColors.neutroFont.withValues(alpha: 0.8),
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              widget.controller.isExpanded
                ? widget.controller.collapse()
                : widget.controller.expand();
              setState(() {});
            },
            icon: Icon(
              widget.controller.isExpanded
                ? Icons.arrow_upward
                : Icons.arrow_downward,
              color: AppColors.neutroFont.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}