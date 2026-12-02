import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

import '../model/titik_serah_terima.dart';

class TitikSerahTerimaRepository {
  TitikSerahTerimaRepository._() : _factoryForTesting = null;

  TitikSerahTerimaRepository.forTesting(DatabaseFactory factory)
    : _factoryForTesting = factory;

  static final TitikSerahTerimaRepository instance =
      TitikSerahTerimaRepository._();

  final DatabaseFactory? _factoryForTesting;
  Database? _db;
  final _store = intMapStoreFactory.store('titik_serah_terima');

  Future<Database> get _database async {
    if (_db != null) return _db!;

    final factoryForTesting = _factoryForTesting;
    if (factoryForTesting != null) {
      _db = await factoryForTesting.openDatabase('silog_lokasi_test.db');
    } else if (kIsWeb) {
      _db = await databaseFactoryWeb.openDatabase('silog_lokasi.db');
    } else {
      final dir = await getApplicationDocumentsDirectory();
      _db = await databaseFactoryIo.openDatabase('${dir.path}/silog_lokasi.db');
    }

    return _db!;
  }

  Future<int> simpan(TitikSerahTerima titik) async {
    final db = await _database;
    return _store.add(db, titik.toMap());
  }

  Future<List<TitikSerahTerima>> ambilSemua({String? resi}) async {
    final db = await _database;
    final finder = Finder(
      filter: resi == null ? null : Filter.equals('resi', resi),
      sortOrders: [SortOrder('waktu')],
    );
    final rekaman = await _store.find(db, finder: finder);
    return rekaman
        .map((r) => TitikSerahTerima.fromMap(r.key, r.value))
        .toList();
  }

  Future<TitikSerahTerima?> ambilTerakhir(String resi) async {
    final daftar = await ambilSemua(resi: resi);
    return daftar.isEmpty ? null : daftar.last;
  }
}
