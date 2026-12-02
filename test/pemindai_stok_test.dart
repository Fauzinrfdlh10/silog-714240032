import 'package:flutter_test/flutter_test.dart';
import 'package:silog_app/data/pemindai_stok.dart';

void main() {
  group('KodeBarangPindai', () {
    test('memisahkan kode dan nama dari isi kode QR', () {
      final hasil = KodeBarangPindai.dariTeks('B-1024; Sepatu Lari Pria');

      expect(hasil.kode, 'B-1024');
      expect(hasil.nama, 'Sepatu Lari Pria');
      expect(hasil.namaTampilan, 'Sepatu Lari Pria');
    });

    test('memakai nama bawaan ketika kode tidak menyertakan nama', () {
      final hasil = KodeBarangPindai.dariTeks('  b-2048  ');

      expect(hasil.kode, 'B-2048');
      expect(hasil.nama, isEmpty);
      expect(hasil.namaTampilan, 'Barang B-2048');
    });
  });
}
