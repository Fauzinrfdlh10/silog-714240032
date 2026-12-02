import 'package:flutter_test/flutter_test.dart';
import 'package:sembast/sembast_memory.dart';
import 'package:silog_app/data/titik_serah_terima_repository.dart';
import 'package:silog_app/model/titik_serah_terima.dart';

void main() {
  test('menyimpan titik diterima dan membacanya kembali', () async {
    final repository = TitikSerahTerimaRepository.forTesting(
      newDatabaseFactoryMemory(),
    );
    await repository.simpan(
      _titik('SLG-2026-001', -6.9, 107.6, DateTime.utc(2026, 12, 2, 9)),
    );
    await repository.simpan(
      _titik('SLG-2026-002', -6.8, 107.5, DateTime.utc(2026, 12, 2, 10)),
    );

    final semua = await repository.ambilSemua();
    final terakhir = await repository.ambilTerakhir('SLG-2026-002');

    expect(semua.map((titik) => titik.resi), ['SLG-2026-001', 'SLG-2026-002']);
    expect(terakhir?.lintang, -6.8);
    expect(terakhir?.bujur, 107.5);
    expect(terakhir?.ketelitian, 12);
  });
}

TitikSerahTerima _titik(
  String resi,
  double lintang,
  double bujur,
  DateTime waktu,
) => TitikSerahTerima(
  resi: resi,
  lintang: lintang,
  bujur: bujur,
  ketelitian: 12,
  waktu: waktu,
);
