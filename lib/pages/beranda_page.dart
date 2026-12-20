import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/buku_card.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final daftarBuku = BukuService.semua;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Selamat Datang
          Stack(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              const Positioned(
                left: 20,
                bottom: 25,
                child: Text(
                  'Selamat datang\ndi PustakaKu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Positioned(
                right: 30,
                top: 45,
                child: Icon(
                  Icons.menu_book,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Judul Statistik
          const Text(
            'Statistik Perpustakaan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Kartu Statistik
          Row(
            children: [
              Expanded(
                child: KartuStatistik(
                  ikon: Icons.library_books,
                  angka: daftarBuku.length,
                  label: 'Total Buku',
                ),
              ),

              Expanded(
                child: KartuStatistik(
                  ikon: Icons.check_circle,
                  angka: BukuService.jumlahTersedia,
                  label: 'Tersedia',
                ),
              ),

              Expanded(
                child: KartuStatistik(
                  ikon: Icons.bookmark,
                  angka: BukuService.jumlahDipinjam,
                  label: 'Dipinjam',
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Koleksi Terbaru
          const Text(
            'Koleksi Terbaru',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Menampilkan 3 buku pertama
          ...daftarBuku.take(3).map(
            (buku) => BukuCard(
              buku: buku,
              onTap: () {
                context.push('/buku/${buku.id}');
              },
            ),
          ),

          const SizedBox(height: 15),

          // Tombol Lihat Semua Buku
          FilledButton(
            onPressed: () => context.go('/buku'),
            child: const Text('Lihat semua buku'),
          ),
        ],
      ),
    );
  }
}
