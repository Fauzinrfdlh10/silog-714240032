MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

# MODUL PRAKTIKUM 10
## PEMANFAATAN FITUR PERANGKAT

### 10.1. Topik Bahasan

Modul ini dilaksanakan pada pertemuan ke-11 sesuai Rencana Pembelajaran Semester mata kuliah Pemrograman IV dan membebani CPMK-01, CPMK-02, dengan cakupan topik sebagai berikut:
* Akses kamera perangkat untuk dokumentasi barang.
* Pemindaian kode barang pada proses bongkar muat.
* Pembacaan koordinat melalui layanan lokasi.
* Penyajian posisi armada pada peta digital.
* Pengelolaan izin akses perangkat dan perbedaan perilaku antara browser dan emulator.

### 10.2. Capaian Pembelajaran

Mahasiswa mampu memanfaatkan fitur perangkat untuk mendukung proses logistik pada aplikasi (CPMK-01, CPMK-02).

### 10.3. Indikator Ketercapaian Pembelajaran

Indikator penilaian pertemuan ke-11 menurut Rencana Pembelajaran Semester adalah:
* Ketepatan pemanfaatan fitur perangkat sesuai kebutuhan kasus
* Keberfungsian fitur pada browser maupun emulator

Indikator tersebut dinyatakan tercapai apabila bukti berikut terlihat pada hasil praktikum:
* Kode barang berhasil terbaca dan datanya tercatat pada aplikasi.
* Koordinat lokasi terbaca beserta tingkat ketelitiannya.
* Posisi tampil pada peta sesuai dengan data koordinat yang diterima.
* Aplikasi menangani penolakan izin akses perangkat tanpa berhenti secara paksa.

### 10.4. Teori Pendukung

#### Akses Fitur Perangkat pada Flutter
Flutter mengakses kemampuan perangkat keras melalui library tambahan yang disebut plugin. Plugin menjembatani kode Dart dengan kode asli tiap platform. Karena itu dukungan sebuah plugin dapat berbeda antar platform, dan hal ini wajib diperiksa pada halaman pub.dev sebelum plugin dipakai. Pada praktikum ini pemilihan plugin diarahkan pada yang mendukung target web agar tetap dapat disimulasikan pada browser.

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 85

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

#### Izin Akses
Kamera dan layanan lokasi termasuk sumber daya sensitif sehingga memerlukan persetujuan pengguna. Pada Android, izin dideklarasikan pada berkas `AndroidManifest.xml` dan diminta saat aplikasi berjalan. Pada browser, izin diminta melalui dialog bawaan browser dan hanya diberikan pada halaman yang diakses melalui HTTPS atau melalui localhost.

Aplikasi harus menangani tiga kemungkinan: izin diberikan, izin ditolak sementara, dan izin ditolak permanen. Pada kondisi ditolak permanen, aplikasi sebaiknya mengarahkan pengguna ke pengaturan sistem, bukan mengulang permintaan izin tanpa henti. Menghentikan aplikasi secara paksa ketika izin ditolak merupakan kesalahan rancangan yang umum dan harus dihindari.

```
[Aplikasi meminta izin]
          |
          v
    <Status izin?>
   /      |       \
  v       v        v
[Diberikan: fitur dijalankan] [Ditolak: pesan dan tombol minta ulang] [Ditolak permanen: arahkan ke pengaturan]
   \      |       /
    v     v      v
[Aplikasi tetap berjalan tanpa berhenti paksa]
```
*Gambar 11. Alur penanganan izin akses perangkat*

#### Pemindaian Kode Barang
Kode barang pada bidang logistik umumnya berupa kode batang satu dimensi seperti EAN-13 dan Code 128, atau kode dua dimensi berupa QR Code. Pemindaian dilakukan dengan mengambil aliran gambar dari kamera lalu menganalisisnya secara berkelanjutan hingga pola kode dikenali. Library `mobile_scanner` menyediakan widget siap pakai yang mengembalikan hasil pemindaian melalui fungsi panggil balik.

Pada proses bongkar muat, pemindaian menggantikan pengetikan manual sehingga kesalahan pencatatan berkurang dan waktu proses jauh lebih singkat. Hasil pemindaian perlu diberi peredam pengulangan (debounce) agar satu kode tidak terbaca berkali-kali dalam sekejap.

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 86

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

#### Layanan Lokasi
Koordinat diperoleh melalui GPS pada perangkat ponsel, atau melalui perkiraan berbasis jaringan pada browser. Setiap pembacaan menyertakan tingkat ketelitian dalam satuan meter yang wajib diperhatikan: koordinat dengan ketelitian 500 meter tidak layak dipakai untuk menandai titik serah terima barang. Library `geolocator` menyediakan pembacaan sekali jalan maupun pemantauan posisi secara berkelanjutan.

#### Peta Digital
Penyajian posisi pada peta dilakukan melalui library `flutter_map` yang memanfaatkan map tile dari OpenStreetMap. Pilihan ini tidak memerlukan kunci API sehingga sesuai untuk kegiatan praktikum. Penanda (marker) dipakai untuk menampilkan posisi armada, sedangkan garis (polyline) dipakai untuk menampilkan jalur perjalanan. Ketika menggunakan layanan map tile publik, ketentuan penggunaannya wajib dipatuhi, termasuk pencantuman atribusi sumber peta.

| Fitur | Library | Browser | Emulator atau perangkat Android |
| :--- | :--- | :--- | :--- |
| Pemindaian kode barang | mobile_scanner | Didukung melalui izin kamera browser | Didukung, hasil lebih stabil |
| Pengambilan foto | image_picker | Didukung, memakai kamera perangkat | Didukung, termasuk galeri |
| Layanan lokasi | geolocator | Ketelitian rendah, berbasis jaringan | Ketelitian tinggi melalui GPS |
| Peta digital | flutter_map | Didukung penuh | Didukung penuh |

*Tabel 11. Dukungan fitur perangkat pada target browser dan target Android*

### 10.5. Alat Pendukung

Perangkat keras, perangkat lunak, dan bahan yang diperlukan pada modul ini adalah:
* Flutter SDK dan Dart SDK.
* Visual Studio Code beserta ekstensi Flutter dan Dart.
* Library `mobile_scanner`, `geolocator`, `flutter_map`, `latlong2`, dan `image_picker`.
* Google Chrome atau Microsoft Edge dengan kamera perangkat yang aktif.
* Emulator Android atau ponsel Android beserta kabel data sebagai perangkat uji tambahan.
* Contoh kode QR atau kode batang tercetak untuk bahan pemindaian.
* Repositori GitHub pribadi praktikan (satu repositori untuk seluruh modul praktikum).

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 87

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

### 10.6. Langkah-langkah Praktikum

#### A. Penyiapan Dependensi dan Izin

1. Buka proyek `silog_app` melalui menu **File > Open Folder** pada Visual Studio Code, lalu buka terminal terintegrasi melalui menu **Terminal > New Terminal**. Buat cabang kerja modul ini pada terminal dengan perintah `git checkout -b praktikum/modul-10`, kemudian pastikan cabang aktif melalui `git branch`.
2. Tambahkan seluruh library yang diperlukan melalui terminal terintegrasi dengan perintah berikut, lalu tunggu hingga `flutter pub get` selesai.

**Kode Program 10.1 Penambahan dependensi fitur perangkat**
```bash
flutter pub add mobile_scanner
flutter pub add geolocator
flutter pub add flutter_map
flutter pub add latlong2
flutter pub add image_picker
flutter pub get
```

3. Buka berkas `android/app/src/main/AndroidManifest.xml` melalui panel Explorer, tambahkan deklarasi izin berikut tepat di dalam elemen `manifest` sebelum elemen `application`, lalu simpan melalui **Ctrl+S**.

**Kode Program 10.2 Deklarasi izin pada AndroidManifest.xml**
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

Catatan: pada target browser, izin kamera dan lokasi hanya diberikan ketika halaman diakses melalui HTTPS atau melalui localhost. Perintah `flutter run -d chrome` sudah memenuhi ketentuan tersebut.

#### B. Pemindaian Kode Barang

1. Buat berkas `lib/tampilan/pindai_page.dart` melalui panel Explorer: klik kanan direktori `lib/tampilan`, pilih **New File**, lalu ketik nama berkas `pindai_page.dart`. Ketik kode berikut, kemudian simpan melalui **Ctrl+S**.

**Kode Program 10.3 Layar pemindaian kode barang**
```dart
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class PindaiPage extends StatefulWidget {
  const PindaiPage({super.key});

  @override
  State<PindaiPage> createState() => _PindaiPageState();
}

class _PindaiPageState extends State<PindaiPage> {
  final MobileScannerController _kontrol = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  final List<String> _hasilPindai = [];
  DateTime _terakhir = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  void _onDeteksi(BarcodeCapture capture) {
    final sekarang = DateTime.now();
    if (sekarang.difference(_terakhir) < const Duration(milliseconds: 800)) {
      return; // peredam pengulangan
    }
    _terakhir = sekarang;

    for (final kode in capture.barcodes) {
      final nilai = kode.rawValue;
      if (nilai == null || _hasilPindai.contains(nilai)) continue;
      setState(() => _hasilPindai.insert(0, nilai));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Kode terbaca: $nilai')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pindai Kode Barang'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => _kontrol.toggleTorch(),
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () => _kontrol.switchCamera(),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 280,
            child: MobileScanner(
              controller: _kontrol,
              onDetect: _onDeteksi,
              errorBuilder: (context, error, child) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Kamera tidak dapat diakses.\n'
                    'Pastikan izin kamera telah diberikan pada browser.\n'
                    '(${error.errorCode})',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('Barang terpindai: ${_hasilPindai.length}'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _hasilPindai.length,
              itemBuilder: (context, i) => ListTile(
                leading: const Icon(Icons.qr_code_2),
                title: Text(_hasilPindai[i]),
                subtitle: Text('Urutan bongkar muat ke-${_hasilPindai.length - i}'),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pop(context, _hasilPindai),
        icon: const Icon(Icons.check),
        label: const Text('Selesai'),
      ),
    );
  }
}
```

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 88-89

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

#### C. Pembacaan Lokasi

1. Buat berkas `lib/data/layanan_lokasi.dart` melalui panel Explorer: klik kanan direktori `lib/data`, pilih **New File**, lalu ketik nama berkas `layanan_lokasi.dart`. Ketik kode berikut, kemudian simpan melalui **Ctrl+S**.

**Kode Program 10.4 Layanan pembacaan koordinat**
```dart
import 'package:geolocator/geolocator.dart';

class LokasiDitolak implements Exception {
  final String pesan;
  LokasiDitolak(this.pesan);

  @override
  String toString() => pesan;
}

class LayananLokasi {
  Future<Position> posisiSekarang() async {
    final aktif = await Geolocator.isLocationServiceEnabled();
    if (!aktif) {
      throw LokasiDitolak('Layanan lokasi pada perangkat belum diaktifkan.');
    }

    var izin = await Geolocator.checkPermission();
    if (izin == LocationPermission.denied) {
      izin = await Geolocator.requestPermission();
    }
    if (izin == LocationPermission.denied) {
      throw LokasiDitolak(
          'Izin lokasi ditolak. Fitur pelacakan tidak dapat digunakan.');
    }
    if (izin == LocationPermission.deniedForever) {
      throw LokasiDitolak(
          'Izin lokasi ditolak permanen. Aktifkan kembali melalui pengaturan perangkat.');
    }

    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Stream<Position> pantauPosisi() => Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 25, // perbarui setiap perpindahan 25 meter
        ),
      );

  double jarakMeter(double lat1, double lon1, double lat2, double lon2) =>
      Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
}
```

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 90-91

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

#### D. Penyajian Posisi Armada pada Peta

1. Buat berkas `lib/tampilan/peta_armada_page.dart` melalui panel Explorer: klik kanan direktori `lib/tampilan`, pilih **New File**, lalu ketik nama berkas `peta_armada_page.dart`. Ketik kode berikut, kemudian simpan melalui **Ctrl+S**.

**Kode Program 10.5 Peta posisi armada**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../data/layanan_lokasi.dart';

class PetaArmadaPage extends StatefulWidget {
  const PetaArmadaPage({super.key});

  @override
  State<PetaArmadaPage> createState() => _PetaArmadaPageState();
}

class _PetaArmadaPageState extends State<PetaArmadaPage> {
  final _layanan = LayananLokasi();
  final _peta = MapController();

  // Titik acuan: Gudang Utama Bandung
  static const _gudang = LatLng(-6.8842, 107.5731);

  LatLng? _posisiSaya;
  String? _pesanError;
  double? _ketelitian;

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
        : _layanan.jarakMeter(_gudang.latitude, _gudang.longitude,
            _posisiSaya!.latitude, _posisiSaya!.longitude);

    return Scaffold(
      appBar: AppBar(title: const Text('Posisi Armada')),
      body: Column(
        children: [
          if (_pesanError != null)
            Container(
              width: double.infinity,
              color: Colors.red.shade50,
              padding: const EdgeInsets.all(12),
              child: Text(_pesanError!,
                  style: TextStyle(color: Colors.red.shade900)),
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
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'id.ac.ulbi.silog',
                ),
                MarkerLayer(
                  markers: [
                    const Marker(
                      point: _gudang,
                      width: 44,
                      height: 44,
                      child: Icon(Icons.warehouse,
                          size: 36, color: Colors.brown),
                    ),
                    if (_posisiSaya != null)
                      Marker(
                        point: _posisiSaya!,
                        width: 44,
                        height: 44,
                        child: const Icon(Icons.local_shipping,
                            size: 36, color: Colors.indigo),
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
                  Text('Koordinat: ${_posisiSaya!.latitude.toStringAsFixed(6)}, '
                      '${_posisiSaya!.longitude.toStringAsFixed(6)}'),
                  Text('Ketelitian: ${_ketelitian?.toStringAsFixed(0)} meter'),
                  Text('Jarak dari gudang: '
                      '${(jarak! / 1000).toStringAsFixed(2)} km'),
                  const SizedBox(height: 8),
                ],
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
```

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 91-93

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

#### E. Pengujian

1. Jalankan aplikasi melalui `flutter run -d chrome` dan buka layar pemindaian. Berikan izin kamera ketika diminta browser.
2. Buka pembangkit kode QR daring pada ponsel, misalnya `https://www.qr-code-generator.com`, buat kode berisi `B-1024; Sepatu Lari Pria`, lalu arahkan layar ponsel ke kamera laptop. Pastikan kode terbaca dan tercatat pada daftar.
3. Hapus izin kamera melalui ikon gembok pada address bar browser, muat ulang halaman melalui **F5**, tolak izin ketika diminta, lalu pastikan aplikasi menampilkan pesan yang jelas tanpa berhenti secara paksa.
4. Buka layar peta melalui tombol pada AppBar layar daftar, tekan **Baca Posisi Saya**, berikan izin lokasi ketika diminta browser, lalu catat koordinat dan tingkat ketelitiannya.
5. Jalankan ulang pengujian pada emulator Android atau ponsel Android, bandingkan tingkat ketelitian lokasi antara browser dan perangkat, lalu tuliskan analisisnya pada jurnal.

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 93

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

#### F. Tugas Praktikum

1. Integrasikan hasil pemindaian dengan modul stok: setiap kode yang terbaca menambah satu unit stok barang bersangkutan pada gudang aktif.
2. Tambahkan pencatatan koordinat pada saat status pengiriman diubah menjadi **Diterima**, lalu tampilkan titik-titik tersebut pada peta.
3. Tambahkan fitur pengambilan foto bukti serah terima menggunakan `image_picker` dan tampilkan preview-nya pada layar detail pengiriman.
4. Susun tabel perbandingan dukungan fitur perangkat antara target browser dan target Android pada jurnal.

#### G. Luaran yang Dinilai

Bentuk penilaian modul ini adalah tugas praktikum dengan kriteria keberfungsian fitur pemindaian kode barang dan penyajian lokasi. jurnal praktikum individu diunggah ke lms ulbi paling lambat $5 \times 24$ jam setelah sesi praktikum. Agar kriteria tersebut dapat dinilai, praktikan menyerahkan luaran berikut:
* Berkas `pindai_page.dart`, `layanan_lokasi.dart`, dan `peta_armada_page.dart`.
* Tangkapan layar kode barang yang berhasil terbaca beserta daftar hasil pemindaian pada aplikasi.
* Tangkapan layar koordinat yang terbaca beserta nilai ketelitiannya dalam meter.
* Tangkapan layar posisi armada dan posisi gudang pada peta digital.
* Tangkapan layar perilaku aplikasi ketika izin kamera atau izin lokasi ditolak.
* Tabel perbandingan dukungan fitur perangkat antara target browser dan target Android.

### 10.7. Panduan Pengumpulan Jurnal Hasil Kegiatan Praktikum

Tugas praktikum modul ini bersifat individu. Setiap praktikan menyusun dan mengunggah sendiri jurnalnya ke LMS ULBI paling lambat $5 \times 24$ jam setelah sesi praktikum berakhir, berupa berkas PDF bernama `NIM_Nama_Modul-XX.pdf`, disertai tautan repositori GitHub pribadi pada cabang `praktikum/modul-XX`.

Sistematika jurnal:
1. Identitas: nama, NIM, kelas, nomor dan judul modul, serta tanggal praktikum.
2. Tujuan praktikum.
3. Alat dan bahan yang digunakan beserta versinya.
4. Langkah kerja, disertai tangkapan layar tiap tahap penting.
5. Kode program beserta penjelasan singkatnya.
6. Hasil eksekusi dan analisisnya, termasuk error yang ditemui beserta penyelesaiannya.
7. Jawaban seluruh butir Tugas Praktikum.
8. Kesimpulan dan kendala.
9. Tautan repositori beserta tangkapan layar riwayat commit.

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 94

---

MODUL PRAKTIKUM PEMROGRAMAN IV
D4 TEKNIK INFORMATIKA

Tangkapan layar wajib memperlihatkan jendela browser atau emulator secara utuh beserta kode programnya, dan memuat nama serta NIM praktikan. Praktikan yang tidak mengumpulkan jurnal memperoleh nilai nol; keterlambatan dan ketidaksesuaian hasil lainnya dikenai pengurangan nilai sesuai kebijakan dosen pengampu.

Seluruh butir pada sub bab Luaran yang Dinilai wajib dilampirkan pada jurnal.

### 10.8. Hasil Capaian Pembelajaran Praktikum

Bentuk dan kriteria penilaian mengikuti Rencana Pembelajaran Semester pertemuan ke-11: Tugas praktikum: keberfungsian fitur pemindaian kode barang dan penyajian lokasi. Jurnal praktikum individu diunggah ke LMS ULBI paling lambat $5 \times 24$ jam setelah sesi praktikum.

Tugas praktikum modul ini bersifat individu dan dinilai dari jurnal praktikum masing-masing praktikan.

Bobotnya 2% dari nilai akhir mata kuliah pada komponen evaluasi Praktikum (Aktivitas Partisipatif) sebesar 15% dari nilai akhir, diukur dari kelengkapan dan mutu luaran pada sub bab Luaran yang Dinilai terhadap indikator penilaian modul ini.

UNIVERSITAS LOGISTIK DAN BISNIS INTERNASIONAL | 95