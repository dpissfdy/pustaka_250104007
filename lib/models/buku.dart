class Buku {
  final int id;
  final String judul;
  final String penulis;
  final int tahun;
  final String kategori;
  final bool tersedia;

  Buku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.tahun,
    required this.kategori,
    this.tersedia = true,
  });

  factory Buku.fromJson(Map<String, dynamic> json) {
    return Buku(
      id: json['id'],
      judul: json['judul'],
      penulis: json['penulis'],
      tahun: json['tahun'],
      kategori: json['kategori'],
      tersedia: json['tersedia'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'penulis': penulis,
      'tahun': tahun,
      'kategori': kategori,
      'tersedia': tersedia,
    };
  }

  String get status {
    return tersedia ? 'Tersedia' : 'Dipinjam';
  }
}
