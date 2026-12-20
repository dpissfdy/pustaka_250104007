import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'pages/beranda_page.dart';
import 'pages/daftar_buku_page.dart';
import 'pages/tambah_buku_page.dart';
import 'pages/detail_buku_page.dart';
import 'widgets/main_layout.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) {
            return const BerandaPage();
          },
        ),

        GoRoute(
          path: '/buku',
          builder: (context, state) {
            return const DaftarBukuPage();
          },
        ),

        GoRoute(
          path: '/buku/:id',
          builder: (context, state) {
            final id = int.tryParse(
              state.pathParameters['id'] ?? '',
            );

            return DetailBukuPage(id: id ?? -1);
          },
        ),

        GoRoute(
          path: '/tambah',
          builder: (context, state) {
            return const TambahBukuPage();
          },
        ),
      ],
    ),
  ],

  errorBuilder: (context, state) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 80,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              '404 - Halaman tidak ditemukan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  },
);
