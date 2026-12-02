import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/layanan_lokasi.dart';
import '../data/titik_serah_terima_repository.dart';
import '../model/pengiriman.dart';
import '../model/titik_serah_terima.dart';

class DetailPengirimanPage extends StatefulWidget {
  const DetailPengirimanPage({required this.pengiriman, super.key});

  final Pengiriman pengiriman;

  @override
  State<DetailPengirimanPage> createState() => _DetailPengirimanPageState();
}

class _DetailPengirimanPageState extends State<DetailPengirimanPage> {
  final _layananLokasi = LayananLokasi();
  final _titikRepo = TitikSerahTerimaRepository.instance;
  final _picker = ImagePicker();

  TitikSerahTerima? _titikTersimpan;
  Uint8List? _fotoBukti;
  String? _namaFoto;
  bool _memprosesStatus = false;
  bool _mengambilFoto = false;

  Pengiriman get pengiriman => widget.pengiriman;

  @override
  void initState() {
    super.initState();
    _muatTitikTersimpan();
  }

  Future<void> _muatTitikTersimpan() async {
    if (pengiriman.status != 'Diterima') return;
    try {
      final titik = await _titikRepo.ambilTerakhir(pengiriman.resi);
      if (!mounted || titik == null) return;
      setState(() => _titikTersimpan = titik);
    } catch (_) {
      // Riwayat titik tidak wajib ada saat layar dibuka.
    }
  }

  Future<void> _tandaiDiterima() async {
    if (_memprosesStatus || pengiriman.status == 'Diterima') return;
    setState(() => _memprosesStatus = true);

    try {
      final posisi = await _layananLokasi.posisiSekarang();
      final titik = TitikSerahTerima(
        resi: pengiriman.resi,
        lintang: posisi.latitude,
        bujur: posisi.longitude,
        ketelitian: posisi.accuracy,
        waktu: DateTime.now(),
      );
      await _titikRepo.simpan(titik);
      final berhasil = pengiriman.ubahStatus('Diterima');
      if (!mounted) return;
      if (!berhasil) {
        _pesan('Status pengiriman tidak dapat diubah menjadi Diterima.');
        return;
      }
      setState(() => _titikTersimpan = titik);
      _pesan('Status Diterima. Koordinat dan ketelitian berhasil dicatat.');
    } on LokasiDitolak catch (e) {
      if (mounted) _pesan(e.pesan);
    } catch (e) {
      if (mounted) _pesan('Gagal mencatat posisi: $e');
    } finally {
      if (mounted) setState(() => _memprosesStatus = false);
    }
  }

  Future<void> _pilihFoto(ImageSource sumber) async {
    if (_mengambilFoto) return;
    setState(() => _mengambilFoto = true);

    try {
      final foto = await _picker.pickImage(
        source: sumber,
        imageQuality: 80,
        maxWidth: 1600,
      );
      if (foto == null) return;
      final bytes = await foto.readAsBytes();
      if (!mounted) return;
      setState(() {
        _fotoBukti = bytes;
        _namaFoto = foto.name;
      });
      _pesan('Foto bukti serah terima berhasil diambil.');
    } catch (e) {
      if (mounted) _pesan('Gagal mengambil foto: $e');
    } finally {
      if (mounted) setState(() => _mengambilFoto = false);
    }
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(teks)));
  }

  String _formatTanggal(DateTime tanggal) {
    const namaBulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${tanggal.day} ${namaBulan[tanggal.month - 1]} ${tanggal.year}';
  }

  String _formatWaktu(DateTime waktu) {
    final jam = waktu.hour.toString().padLeft(2, '0');
    final menit = waktu.minute.toString().padLeft(2, '0');
    return '${_formatTanggal(waktu)} $jam:$menit';
  }

  Future<void> _konfirmasiHapus(BuildContext context) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus pengiriman?'),
        content: Text(
          'Pengiriman ${pengiriman.resi} akan dihapus dari daftar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi == true && context.mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final barang = pengiriman.barang;
    final beratSatuan = barang?.beratKg ?? 0;
    final totalBerat = beratSatuan * pengiriman.jumlah;
    final totalNilai = (barang?.hargaSatuan ?? 0) * pengiriman.jumlah;
    final pelanggan = pengiriman.pelanggan;
    final sudahDiterima = pengiriman.status == 'Diterima';

    return Scaffold(
      appBar: AppBar(title: Text(pengiriman.resi)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Informasi Pengiriman', style: _judulBagian(context)),
            const Divider(height: 20),
            _BarisDetail(label: 'Nomor Resi', nilai: pengiriman.resi),
            _BarisDetail(label: 'Status', nilai: pengiriman.status),
            _BarisDetail(
              label: 'Gudang Asal',
              nilai: pengiriman.asal?.nama ?? 'Gudang pusat',
            ),
            _BarisDetail(label: 'Kota Tujuan', nilai: pengiriman.kotaTujuan),
            _BarisDetail(
              label: 'Penerima',
              nilai: pelanggan?.nama ?? 'Data penerima belum tersedia',
            ),
            if (pelanggan != null)
              _BarisDetail(label: 'Alamat Penerima', nilai: pelanggan.alamat),
            _BarisDetail(
              label: 'Tanggal Kirim',
              nilai: _formatTanggal(pengiriman.tanggal),
            ),
            const SizedBox(height: 20),
            Text('Status dan Titik Serah Terima', style: _judulBagian(context)),
            const Divider(height: 20),
            Text(
              sudahDiterima
                  ? 'Pengiriman sudah berstatus Diterima.'
                  : 'Saat status diubah menjadi Diterima, koordinat lokasi '
                        'perangkat akan dicatat dan ditampilkan pada peta.',
            ),
            if (_titikTersimpan != null) ...[
              const SizedBox(height: 8),
              _BarisDetail(
                label: 'Koordinat',
                nilai:
                    '${_titikTersimpan!.lintang.toStringAsFixed(6)}, '
                    '${_titikTersimpan!.bujur.toStringAsFixed(6)}',
              ),
              _BarisDetail(
                label: 'Ketelitian',
                nilai:
                    '${_titikTersimpan!.ketelitian.toStringAsFixed(0)} meter',
              ),
              _BarisDetail(
                label: 'Waktu Diterima',
                nilai: _formatWaktu(_titikTersimpan!.waktu),
              ),
            ],
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: sudahDiterima || _memprosesStatus
                    ? null
                    : _tandaiDiterima,
                icon: _memprosesStatus
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: Text(
                  sudahDiterima ? 'Sudah Diterima' : 'Tandai Diterima',
                ),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Rincian Barang', style: _judulBagian(context)),
            const Divider(height: 20),
            _BarisDetail(label: 'Kode Barang', nilai: barang?.kode ?? '-'),
            _BarisDetail(
              label: 'Nama Barang',
              nilai: barang?.nama ?? 'Barang logistik',
            ),
            _BarisDetail(
              label: 'Jumlah',
              nilai: '${pengiriman.jumlah} ${barang?.satuan ?? 'pcs'}',
            ),
            _BarisDetail(
              label: 'Berat Barang',
              nilai: '${beratSatuan.toStringAsFixed(1)} kg / satuan',
            ),
            _BarisDetail(
              label: 'Total Berat',
              nilai: '${totalBerat.toStringAsFixed(1)} kg',
            ),
            _BarisDetail(
              label: 'Nilai Barang',
              nilai: 'Rp${totalNilai.toStringAsFixed(0)}',
            ),
            const SizedBox(height: 20),
            Text('Bukti Serah Terima', style: _judulBagian(context)),
            const Divider(height: 20),
            if (_fotoBukti == null)
              Text(
                'Belum ada foto bukti serah terima.',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              )
            else
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  _fotoBukti!,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 120,
                    alignment: Alignment.center,
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    child: const Text('Pratinjau foto tidak dapat dimuat'),
                  ),
                ),
              ),
            if (_namaFoto != null) ...[
              const SizedBox(height: 6),
              Text(
                _namaFoto!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _mengambilFoto
                        ? null
                        : () => _pilihFoto(ImageSource.camera),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: const Text('Ambil Foto'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _mengambilFoto
                        ? null
                        : () => _pilihFoto(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text('Galeri'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(context, false),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali ke Daftar'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _konfirmasiHapus(context),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus Pengiriman'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                  foregroundColor: Theme.of(context).colorScheme.error,
                  side: BorderSide(color: Theme.of(context).colorScheme.error),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle? _judulBagian(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium
          ?.copyWith(fontWeight: FontWeight.w600);
}

class _BarisDetail extends StatelessWidget {
  const _BarisDetail({required this.label, required this.nilai});

  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: style?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const Text(': '),
          Expanded(child: Text(nilai, style: style)),
        ],
      ),
    );
  }
}
