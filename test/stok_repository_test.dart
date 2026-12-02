import 'package:flutter_test/flutter_test.dart';
import 'package:sembast/sembast_memory.dart';
import 'package:silog_app/data/stok_repository.dart';
import 'package:silog_app/model/stok.dart';

void main() {
  test(
    'search matches names case-insensitively within the selected warehouse',
    () async {
      final repository = StokRepository.forTesting(newDatabaseFactoryMemory());
      await repository.simpan(_stok('BRG-001', 'Beras Premium', 'GDG-BDG'));
      await repository.simpan(_stok('BRG-002', 'Minyak Goreng', 'GDG-BDG'));
      await repository.simpan(_stok('BRG-003', 'Beras Organik', 'GDG-JKT'));

      final hasil = await repository.ambilSemua(
        kodeGudang: 'GDG-BDG',
        namaBarang: 'bErAs',
      );

      expect(hasil.map((stok) => stok.namaBarang), ['Beras Premium']);
    },
  );

  test('tambahSatuUnit membuat dan menambah stok pada gudang aktif', () async {
    final repository = StokRepository.forTesting(newDatabaseFactoryMemory());

    final pertama = await repository.tambahSatuUnit(
      kodeBarang: 'b-1024',
      namaBarang: 'Sepatu Lari Pria',
      kodeGudang: 'GDG-BDG',
    );
    final kedua = await repository.tambahSatuUnit(
      kodeBarang: 'B-1024',
      namaBarang: 'Sepatu Lari Pria',
      kodeGudang: 'GDG-BDG',
    );
    final gudangLain = await repository.tambahSatuUnit(
      kodeBarang: 'B-1024',
      namaBarang: 'Sepatu Lari Pria',
      kodeGudang: 'GDG-JKT',
    );

    expect(pertama.jumlah, 1);
    expect(kedua.jumlah, 2);
    expect(gudangLain.jumlah, 1);

    final gudangBandung = await repository.ambilSemua(kodeGudang: 'GDG-BDG');
    expect(gudangBandung, hasLength(1));
    expect(gudangBandung.single.kodeBarang, 'B-1024');
    expect(gudangBandung.single.jumlah, 2);
  });
}

Stok _stok(String kode, String nama, String gudang) => Stok(
  kodeBarang: kode,
  namaBarang: nama,
  kodeGudang: gudang,
  jumlah: 10,
  diperbaruiPada: DateTime.utc(2026, 11, 15),
);
