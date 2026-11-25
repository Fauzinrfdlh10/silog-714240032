import 'package:flutter/material.dart';

import '../data/order_api.dart';
import '../data/order_repository.dart';
import '../model/order.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final _repository = OrderRepository();
  late Future<List<Order>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repository.ambilDenganCadangan();
  }

  @override
  void dispose() {
    _repository.tutup();
    super.dispose();
  }

  Future<void> _muatUlang() async {
    setState(() {
      _future = _repository.ambilDenganCadangan();
    });
  }

  Future<void> _kirimContoh() async {
    try {
      final hasil = await _repository.kirimOrder(
        Order(
          idPelanggan: 7,
          judul: 'Order pengiriman Bandung - Surabaya',
          keterangan: '3 koli, berat total 42 kg, layanan reguler',
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Order terkirim dengan id ${hasil.id}')),
      );
    } on GagalApi catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Gagal: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order dari Layanan Web'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            icon: const Icon(Icons.refresh),
            onPressed: _muatUlang,
          ),
        ],
      ),
      body: FutureBuilder<List<Order>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.cloud_off, size: 56, color: Colors.grey),
                    const SizedBox(height: 12),
                    Text('${snapshot.error}', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _muatUlang,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final data = snapshot.data ?? [];
          if (data.isEmpty) {
            return const Center(child: Text('Belum ada order yang tercatat'));
          }

          final pesanPeringatan = _repository.pesanPeringatan;
          return Column(
            children: [
              if (pesanPeringatan != null)
                MaterialBanner(
                  content: Text(pesanPeringatan),
                  leading: const Icon(Icons.info_outline),
                  actions: const [],
                ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _muatUlang,
                  child: ListView.separated(
                    itemCount: data.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      final order = data[i];
                      return ListTile(
                        leading: CircleAvatar(child: Text('${order.id}')),
                        title: Text(
                          order.judul,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          order.keterangan,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: Text('Plg ${order.idPelanggan}'),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _kirimContoh,
        icon: const Icon(Icons.cloud_upload),
        label: const Text('Kirim Order'),
      ),
    );
  }
}
