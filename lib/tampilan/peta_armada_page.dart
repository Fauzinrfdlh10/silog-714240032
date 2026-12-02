import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../data/layanan_lokasi.dart';
import '../data/titik_serah_terima_repository.dart';
import '../model/titik_serah_terima.dart';

class PetaArmadaPage extends StatefulWidget {
  const PetaArmadaPage({super.key});

  @override
  State<PetaArmadaPage> createState() => _PetaArmadaPageState();
}

class _PetaArmadaPageState extends State<PetaArmadaPage> {
  final _layanan = LayananLokasi();
  final _peta = MapController();
  final _repoTitik = TitikSerahTerimaRepository.instance;

  // Titik acuan: Gudang Utama Bandung
  static const _gudang = LatLng(-6.8842, 107.5731);

  LatLng? _posisiSaya;
  String? _pesanError;
  double? _ketelitian;
  List<TitikSerahTerima> _titikSerah = [];

  @override
  void initState() {
    super.initState();
    _muatTitikSerah();
  }

  Future<void> _muatTitikSerah() async {
    try {
      final data = await _repoTitik.ambilSemua();
      if (!mounted) return;
      setState(() => _titikSerah = data);
      _sesuaikanPeta();
    } catch (_) {
      // Peta tetap dapat dipakai walau riwayat titik belum tersedia.
    }
  }

  void _sesuaikanPeta() {
    if (_titikSerah.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final titik = <LatLng>[
        _gudang,
        ..._titikSerah.map((t) => LatLng(t.lintang, t.bujur)),
        ?_posisiSaya,
      ];
      try {
        _peta.fitCamera(
          CameraFit.bounds(
            bounds: LatLngBounds.fromPoints(titik),
            padding: const EdgeInsets.all(48),
          ),
        );
      } catch (_) {
        // Peta belum siap; posisi awal tetap dipakai.
      }
    });
  }

  Future<void> _bacaPosisi() async {
    setState(() => _pesanError = null);
    try {
      final Position p = await _layanan.posisiSekarang();
      final titik = LatLng(p.latitude, p.longitude);
      setState(() {
        _posisiSaya = titik;
        _ketelitian = p.accuracy;
      });
      _peta.move(titik, 14);
    } on LokasiDitolak catch (e) {
      setState(() => _pesanError = e.pesan);
    } catch (e) {
      setState(() => _pesanError = 'Gagal membaca lokasi: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final jarak = _posisiSaya == null
        ? null
        : _layanan.jarakMeter(
            _gudang.latitude,
            _gudang.longitude,
            _posisiSaya!.latitude,
            _posisiSaya!.longitude,
          );

    return Scaffold(
      appBar: AppBar(title: const Text('Posisi Armada')),
      body: Column(
        children: [
          if (_pesanError != null)
            Container(
              width: double.infinity,
              color: Colors.red.shade50,
              padding: const EdgeInsets.all(12),
              child: Text(
                _pesanError!,
                style: TextStyle(color: Colors.red.shade900),
              ),
            ),
          Expanded(
            child: FlutterMap(
              mapController: _peta,
              options: const MapOptions(
                initialCenter: _gudang,
                initialZoom: 12,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'id.ac.ulbi.silog',
                ),
                MarkerLayer(
                  markers: [
                    const Marker(
                      point: _gudang,
                      width: 44,
                      height: 44,
                      child: Icon(
                        Icons.warehouse,
                        size: 36,
                        color: Colors.brown,
                      ),
                    ),
                    ..._titikSerah.map(
                      (t) => Marker(
                        point: LatLng(t.lintang, t.bujur),
                        width: 40,
                        height: 40,
                        child: Tooltip(
                          message:
                              '${t.resi} · ${t.waktu.day}/${t.waktu.month}/'
                              '${t.waktu.year} '
                              '${t.waktu.hour.toString().padLeft(2, '0')}:'
                              '${t.waktu.minute.toString().padLeft(2, '0')}',
                          child: const Icon(
                            Icons.check_circle,
                            size: 32,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ),
                    if (_posisiSaya != null)
                      Marker(
                        point: _posisiSaya!,
                        width: 44,
                        height: 44,
                        child: const Icon(
                          Icons.local_shipping,
                          size: 36,
                          color: Colors.indigo,
                        ),
                      ),
                  ],
                ),
                if (_posisiSaya != null)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: [_gudang, _posisiSaya!],
                        strokeWidth: 3,
                        color: Colors.indigo,
                      ),
                    ],
                  ),
                const RichAttributionWidget(
                  attributions: [
                    TextSourceAttribution('OpenStreetMap contributors'),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                if (_posisiSaya != null) ...[
                  Text(
                    'Koordinat: ${_posisiSaya!.latitude.toStringAsFixed(6)}, '
                    '${_posisiSaya!.longitude.toStringAsFixed(6)}',
                  ),
                  Text('Ketelitian: ${_ketelitian?.toStringAsFixed(0)} meter'),
                  Text(
                    'Jarak dari gudang: '
                    '${(jarak! / 1000).toStringAsFixed(2)} km',
                  ),
                  const SizedBox(height: 8),
                ],
                Text('Titik serah terima: ${_titikSerah.length}'),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _bacaPosisi,
                    icon: const Icon(Icons.my_location),
                    label: const Text('Baca Posisi Saya'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
