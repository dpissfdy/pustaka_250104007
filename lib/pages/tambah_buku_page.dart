import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../models/buku.dart';
import '../data/buku_service.dart';
import '../core/validators.dart';
import '../widgets/konten_terpusat.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();

  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _tahunController = TextEditingController();

  String? _kategori;
  bool _tersedia = true;

  void _simpanBuku() {
    if (_formKey.currentState!.validate()) {
      final buku = Buku(
        id: BukuService.idBaru,
        judul: _judulController.text.trim(),
        penulis: _penulisController.text.trim(),
        tahun: int.parse(_tahunController.text),
        kategori: _kategori!,
        tersedia: _tersedia,
      );

      BukuService.tambah(buku);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Buku ${buku.judul} berhasil ditambahkan',
          ),
        ),
      );

      _resetForm();

      // Navigasi ke halaman Daftar Buku
      context.go('/buku');
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();

    _judulController.clear();
    _penulisController.clear();
    _tahunController.clear();

    setState(() {
      _kategori = null;
      _tersedia = true;
    });
  }

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _tahunController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KontenTerpusat(
      lebarMaks: 480,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          autovalidateMode:
              AutovalidateMode.onUserInteraction,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Form Tambah Buku',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Judul Buku
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Buku',
                  hintText: 'Masukkan judul buku',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                ),
                validator: (v) {
                  final error = Validators.wajib(v, 'Judul');

                  if (error != null) return error;

                  if (v!.trim().length < 3) {
                    return 'Judul minimal 3 karakter';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Penulis
              TextFormField(
                controller: _penulisController,
                decoration: const InputDecoration(
                  labelText: 'Penulis',
                  hintText: 'Masukkan nama penulis',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (v) =>
                    Validators.wajib(v, 'Penulis'),
              ),

              const SizedBox(height: 16),

              // Tahun Terbit
              TextFormField(
                controller: _tahunController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun Terbit',
                  hintText: 'Contoh: 2020',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                validator: Validators.tahun,
              ),

              const SizedBox(height: 16),

              // Kategori
              DropdownButtonFormField<String>(
                initialValue: _kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Novel',
                    child: Text('Novel'),
                  ),
                  DropdownMenuItem(
                    value: 'Pengembangan Diri',
                    child: Text('Pengembangan Diri'),
                  ),
                  DropdownMenuItem(
                    value: 'Teknologi',
                    child: Text('Teknologi'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _kategori = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Kategori wajib dipilih';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Status Buku
              SwitchListTile(
                title: const Text('Buku tersedia'),
                subtitle: Text(
                  _tersedia ? 'Tersedia' : 'Dipinjam',
                ),
                value: _tersedia,
                onChanged: (value) {
                  setState(() {
                    _tersedia = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              // Tombol Simpan
              FilledButton.icon(
                onPressed: _simpanBuku,
                icon: const Icon(Icons.save),
                label: const Text('Simpan'),
              ),

              const SizedBox(height: 10),

              // Tombol Reset
              OutlinedButton.icon(
                onPressed: _resetForm,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
