import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

import '../model/order.dart';
import 'order_api.dart';

class OrderRepository {
  OrderRepository({OrderApi? api})
    : _api = api ?? OrderApi(),
      _factoryForTesting = null;

  OrderRepository.forTesting(DatabaseFactory factory, {required OrderApi api})
    : this._(factory, api);

  OrderRepository._(DatabaseFactory factory, this._api)
    : _factoryForTesting = factory;

  final OrderApi _api;
  final DatabaseFactory? _factoryForTesting;
  final _store = intMapStoreFactory.store('order');
  Database? _db;
  String? pesanPeringatan;

  Future<Database> get _database async {
    if (_db != null) return _db!;

    final factoryForTesting = _factoryForTesting;
    if (factoryForTesting != null) {
      _db = await factoryForTesting.openDatabase('silog_order_test.db');
    } else if (kIsWeb) {
      _db = await databaseFactoryWeb.openDatabase('silog.db');
    } else {
      final dir = await getApplicationDocumentsDirectory();
      _db = await databaseFactoryIo.openDatabase('${dir.path}/silog.db');
    }

    return _db!;
  }

  Future<List<Order>> ambilDenganCadangan() async {
    pesanPeringatan = null;
    try {
      final daring = await _api.ambilDaftar();
      await _simpanSemua(daring);
      return daring;
    } on GagalApi catch (e) {
      final lokal = await _ambilSemua();
      if (lokal.isEmpty) rethrow;
      pesanPeringatan = 'Menampilkan data tersimpan. $e';
      return lokal;
    }
  }

  Future<void> _simpanSemua(List<Order> orders) async {
    final db = await _database;
    await db.transaction((txn) async {
      await _store.delete(txn);
      for (final order in orders) {
        final data = <String, Object?>{...order.toJson(), 'id': order.id};
        final id = order.id;
        if (id == null) {
          await _store.add(txn, data);
        } else {
          await _store.record(id).put(txn, data);
        }
      }
    });
  }

  Future<List<Order>> _ambilSemua() async {
    final db = await _database;
    final records = await _store.find(db);
    return records
        .map(
          (record) => Order.fromJson(Map<String, dynamic>.from(record.value)),
        )
        .toList();
  }

  Future<Order> kirimOrder(Order order) => _api.kirimOrder(order);

  Future<void> tutup() async {
    _api.tutup();
    await _db?.close();
  }
}
