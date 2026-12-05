import 'package:favorite_phrases/core/constants/themes/app_themes.dart';
import 'package:material_ui/material_ui.dart';

class const Button({
  required final String label,
  required final IconData icon,
  required final VoidCallback onPressed,
  required final Color backgroundColor,
  required final Color foregroundColor,
  final double height = 40,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: AppThemes.largeBorderRadius,
      color: backgroundColor,
      child: InkWell(
        borderRadius: AppThemes.largeBorderRadius,
        onTap: onPressed,
        child: SizedBox(
          height: height,
          child: Row(
            mainAxisAlignment: .center,
            children: [
              Icon(icon, color: foregroundColor),
              Text(label, style: TextStyle(color: foregroundColor)),
            ],
          ),
        ),
      ),
    );
  }
}