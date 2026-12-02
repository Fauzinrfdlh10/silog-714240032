# Tugas Praktikum Modul 10 — Pemanfaatan Fitur Perangkat

## Ringkasan Implementasi

| Butir Tugas | Implementasi |
| :--- | :--- |
| 1. Integrasi hasil pindai dengan stok | Setiap kode yang terbaca diurai menjadi kode dan nama barang, lalu `StokRepository.tambahSatuUnit()` menambah satu unit pada gudang aktif. Gudang aktif dibaca dari `Preferensi.ambilGudangTerakhir()` dengan bawaan `GDG-BDG`. |
| 2. Koordinat saat status Diterima | Detail pengiriman memiliki tombol **Tandai Diterima**. Koordinat dan ketelitian dibaca melalui `LayananLokasi`, disimpan di koleksi Sembast `titik_serah_terima`, lalu status pengiriman diubah menjadi `Diterima`. Titik ditampilkan sebagai marker hijau pada `PetaArmadaPage`. |
| 3. Foto bukti serah terima | Detail pengiriman memakai `image_picker` untuk mengambil foto dari kamera atau galeri. Hasilnya ditampilkan sebagai pratinjau (`Image.memory`) pada layar detail. |
| 4. Tabel perbandingan | Disusun pada bagian berikut. |

## Tabel Perbandingan Dukungan Fitur Perangkat

| Fitur | Library dan Versi | Browser (Chrome/Edge) | Android (emulator/ponsel) | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Pemindaian kode barang | `mobile_scanner` 7.5.0 | Didukung melalui izin kamera browser; halaman harus HTTPS atau `localhost`. | Didukung, hasil lebih stabil dan kamera belakang dapat dipilih. | Browser memakai kamera yang terpasang pada laptop; pencahayaan dan jarak sangat memengaruhi keberhasilan. |
| Pengambilan foto bukti | `image_picker` 1.2.4 | Didukung; pada desktop biasanya membuka pemilih berkas/kamera perangkat. | Didukung, termasuk kamera dan galeri. | Pada Android, izin kamera perlu sudah diberikan; jika ditolak, aplikasi menampilkan pesan dan tidak berhenti paksa. |
| Layanan lokasi | `geolocator` 14.1.2 | Berbasis jaringan/Wi-Fi; ketelitian umumnya lebih rendah dan bergantung pada penyedia browser. | Berbasis GPS; ketelitian umumnya lebih tinggi, terutama di luar ruangan. | Nilai `accuracy` tetap harus diperiksa sebelum koordinat dipakai sebagai titik serah terima. |
| Peta digital | `flutter_map` 8.4.0 + `latlong2` 0.10.1 | Didukung penuh melalui tile OpenStreetMap. | Didukung penuh. | Atribusi OpenStreetMap wajib ditampilkan; tidak memerlukan API key. |
| Penanganan izin ditolak | Bawaan browser/plugin | Menampilkan pesan melalui `errorBuilder` atau `SnackBar`; aplikasi tetap berjalan. | Menampilkan pesan; izin permanen diarahkan ke pengaturan perangkat. | Aplikasi tidak boleh menutup paksa saat izin ditolak. |

## Catatan Pengujian

1. Buka **Pindai Kode Barang**, pindai QR berisi `B-1024; Sepatu Lari Pria`, lalu periksa **Stok Gudang**: kode `B-1024` bertambah satu unit pada gudang aktif.
2. Buka detail pengiriman, tekan **Tandai Diterima**, izinkan lokasi, lalu periksa koordinat dan ketelitian yang muncul.
3. Buka **Posisi Armada**; titik serah terima tampil sebagai marker hijau dan jumlahnya tertera di bawah peta.
4. Buka detail pengiriman, tekan **Ambil Foto** atau **Galeri**, lalu pastikan pratinjau foto tampil.
5. Ulangi pengujian izin kamera dan lokasi dengan menolak izin; aplikasi harus tetap berjalan dan menampilkan pesan yang jelas.
