class KodeBarangPindai {
  const KodeBarangPindai({required this.kode, required this.nama});

  final String kode;
  final String nama;

  /// Memecah isi kode menjadi kode barang dan nama barang.
  /// Contoh: `B-1024; Sepatu Lari Pria`.
  factory KodeBarangPindai.dariTeks(String teks) {
    final bagian = teks.split(RegExp(r'[;|\n]'));
    final kode = bagian.first.trim().toUpperCase();
    final nama = bagian.skip(1).join(' ').trim();
    return KodeBarangPindai(kode: kode, nama: nama);
  }

  String get namaTampilan => nama.isEmpty ? 'Barang $kode' : nama;
}
