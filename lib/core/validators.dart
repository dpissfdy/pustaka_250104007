class Validators {
  static String? wajib(String? v, [String label = 'Field']) {
    if (v == null || v.trim().isEmpty) {
      return '$label wajib diisi';
    }

    return null;
  }

  static String? tahun(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Tahun terbit wajib diisi';
    }

    final int? angka = int.tryParse(v);

    if (angka == null) {
      return 'Tahun harus berupa angka';
    }

    if (angka < 1900 || angka > DateTime.now().year) {
      return 'Tahun harus antara 1900 sampai ${DateTime.now().year}';
    }

    return null;
  }
}
