import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sembast/sembast_memory.dart';
import 'package:silog_app/data/order_api.dart';
import 'package:silog_app/data/order_repository.dart';

void main() {
  test('uses saved orders and warns when the network is unavailable', () async {
    var offline = false;
    final client = MockClient((request) async {
      if (offline) throw const SocketException('offline');
      return http.Response(
        jsonEncode([
          {'id': 42, 'userId': 7, 'title': 'Order Bandung', 'body': '3 koli'},
        ]),
        200,
      );
    });
    final repository = OrderRepository.forTesting(
      newDatabaseFactoryMemory(),
      api: OrderApi(client: client),
    );

    final online = await repository.ambilDenganCadangan();
    expect(online.single.id, 42);
    expect(repository.pesanPeringatan, isNull);

    offline = true;
    final cached = await repository.ambilDenganCadangan();

    expect(cached.single.judul, 'Order Bandung');
    expect(repository.pesanPeringatan, contains('Menampilkan data tersimpan.'));
    await repository.tutup();
  });

  test('rethrows the API error when no local orders are available', () async {
    final repository = OrderRepository.forTesting(
      newDatabaseFactoryMemory(),
      api: OrderApi(
        client: MockClient((_) async => throw const SocketException('offline')),
      ),
    );

    await expectLater(
      repository.ambilDenganCadangan(),
      throwsA(isA<GagalApi>()),
    );
    expect(repository.pesanPeringatan, isNull);
    await repository.tutup();
  });

  test('translates browser network failures into an API error', () async {
    final repository = OrderRepository.forTesting(
      newDatabaseFactoryMemory(),
      api: OrderApi(
        client: MockClient(
          (_) async => throw http.ClientException('Failed to fetch'),
        ),
      ),
    );

    await expectLater(
      repository.ambilDenganCadangan(),
      throwsA(
        isA<GagalApi>().having(
          (error) => error.pesan,
          'pesan',
          'Tidak dapat terhubung ke layanan web',
        ),
      ),
    );
    await repository.tutup();
  });
}
