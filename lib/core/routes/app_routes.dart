import 'package:material_ui/material_ui.dart';

final class const AppRoutes._() {
  static Route<dynamic> navigate({required Widget screen}) {
    return PageRouteBuilder(
      pageBuilder: (_, _, _) => screen,
      transitionDuration: const Duration(milliseconds: 350),
      reverseTransitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (_, animation, _, child) {
        const curve = Curves.easeInOut;
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation, 
            curve: curve
          ), 
          child: child,
        );
      },
    );
  }
}