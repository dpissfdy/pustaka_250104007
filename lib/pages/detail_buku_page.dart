import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';

class DetailBukuPage extends StatelessWidget {
  final int id;

  const DetailBukuPage({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final buku = BukuService.cariById(id);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Container(
            width: 500,
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (buku == null) ...[
                  const Center(
                    child: Text(
                      'Buku tidak ditemukan',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ] else ...[
                  const Icon(
                    Icons.menu_book,
                    size: 60,
                    color: Colors.deepPurple,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    buku.judul,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 30),
                  Text('ID Buku: ${buku.id}'),
                  const SizedBox(height: 12),
                  Text('Penulis: ${buku.penulis}'),
                  const SizedBox(height: 12),
                  Text('Tahun Terbit: ${buku.tahun}'),
                  const SizedBox(height: 12),
                  Text('Kategori: ${buku.kategori}'),
                  const SizedBox(height: 12),
                  Chip(
                    label: Text(buku.status),
                    backgroundColor: buku.tersedia
                        ? Colors.green.shade100
                        : Colors.orange.shade100,
                  ),
                ],

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => context.go('/buku'),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali ke daftar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
