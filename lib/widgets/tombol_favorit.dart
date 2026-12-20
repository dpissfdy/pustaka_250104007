import 'package:material_ui/material_ui.dart';

class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool favorit = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        setState(() {
          favorit = !favorit;
        });
      },
      icon: Icon(
        favorit ? Icons.favorite : Icons.favorite_border,
        color: favorit ? Colors.red : Colors.grey,
      ),
    );
  }
}
