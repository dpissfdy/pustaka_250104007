import 'package:material_ui/material_ui.dart';

class KartuStatistik extends StatelessWidget {
  final IconData ikon;
  final int angka;
  final String label;

  const KartuStatistik({
    super.key,
    required this.ikon,
    required this.angka,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(ikon, size: 32),
            const SizedBox(height: 10),
            Text(
              angka.toString(),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}
