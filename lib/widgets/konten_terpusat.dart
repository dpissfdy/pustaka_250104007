import 'package:material_ui/material_ui.dart';

class KontenTerpusat extends StatelessWidget {
  final Widget child;
  final double lebarMaks;

  const KontenTerpusat({
    super.key,
    required this.child,
    this.lebarMaks = 1100,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: lebarMaks,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    );
  }
}
