import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/buku_card.dart';
import '../widgets/konten_terpusat.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  late Future<List<Buku>> futureBuku;

  @override
  void initState() {
    super.initState();
    futureBuku = BukuService.muatBuku();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Buku>>(
      future: futureBuku,
      builder: (context, snapshot) {

        // Tampilan loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // Tampilan error
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Terjadi kesalahan: ${snapshot.error}',
            ),
          );
        }

        // Mengambil data buku
        final daftarBuku = snapshot.data ?? [];

        return KontenTerpusat(
          child: LayoutBuilder(
            builder: (context, constraints) {

              final bool layarKecil =
                  constraints.maxWidth < 600;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Menampilkan ${daftarBuku.length} buku',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Expanded(
                    child: layarKecil

                        // Tampilan ListView untuk mobile
                        ? ListView.builder(
                            itemCount: daftarBuku.length,
                            itemBuilder: (context, index) {
                              final buku = daftarBuku[index];

                              return BukuCard(
                                buku: buku,
                                onTap: () {
                                  context.push('/buku/${buku.id}');
                                },
                              );
                            },
                          )

                        // Tampilan GridView untuk desktop
                        : GridView.builder(
                            itemCount: daftarBuku.length,
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 400,
                              mainAxisExtent: 150,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                            ),
                            itemBuilder: (context, index) {
                              final buku = daftarBuku[index];

                              return BukuCard(
                                buku: buku,
                                onTap: () {
                                  context.push('/buku/${buku.id}');
                                },
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
