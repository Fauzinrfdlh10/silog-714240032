# CargoFit — Sistem Optimasi Kapasitas Muatan Kendaraan

## 1. Judul Proyek

**CargoFit — Sistem Optimasi Kapasitas Muatan Kendaraan Berbasis Mobile**

## 2. Latar Belakang dan Permasalahan

Dalam kegiatan logistik dan distribusi, kendaraan digunakan untuk mengangkut barang dari lokasi asal menuju lokasi tujuan. Salah satu tantangan yang sering dihadapi adalah pemanfaatan kapasitas kendaraan yang belum optimal. Barang yang akan dikirim memiliki berat dan dimensi yang berbeda-beda, sedangkan setiap kendaraan mempunyai batas kapasitas berat dan ruang muat.

Perencanaan muatan yang hanya mengandalkan perkiraan dapat menyebabkan ruang kendaraan tidak terpakai secara maksimal, jumlah perjalanan menjadi lebih banyak, atau muatan melebihi kapasitas kendaraan. Kondisi tersebut berpotensi meningkatkan biaya operasional dan mengurangi efisiensi proses distribusi.

Oleh karena itu, diperlukan aplikasi yang membantu pengguna menghitung kapasitas kendaraan dan menyusun rekomendasi kombinasi muatan berdasarkan berat serta volume barang. CargoFit dirancang sebagai sistem pendukung perencanaan muatan agar proses pengangkutan barang menjadi lebih terukur dan efisien.

## 3. Rumusan Permasalahan

1. Bagaimana membantu pengguna mengetahui apakah total berat barang masih sesuai dengan kapasitas maksimum kendaraan?
2. Bagaimana menghitung kebutuhan ruang muat berdasarkan dimensi barang dan kapasitas volume kendaraan?
3. Bagaimana memberikan rekomendasi kombinasi barang yang dapat dimuat agar penggunaan kapasitas kendaraan lebih optimal?

## 4. Pengguna Sasaran

- **Admin logistik atau staf operasional:** memasukkan data kendaraan dan barang yang akan dikirim serta menyusun rencana muatan.
- **Petugas gudang:** menyiapkan barang berdasarkan daftar muatan yang telah direncanakan.
- **Pemilik usaha atau pengelola armada:** memantau pemanfaatan kapasitas kendaraan dan mengevaluasi efisiensi pengiriman.

## 5. Tujuan Proyek

1. Membantu pengguna merencanakan muatan kendaraan berdasarkan batas berat dan volume.
2. Mengurangi risiko kelebihan muatan melalui pemeriksaan kapasitas sebelum pengiriman.
3. Memberikan gambaran tingkat pemanfaatan kapasitas kendaraan untuk mendukung efisiensi distribusi.

## 6. Tiga Fitur Utama

### 6.1 Manajemen Data Kendaraan dan Barang

Pengguna dapat menambahkan, melihat, mengubah, dan menghapus data kendaraan serta barang yang akan dikirim.

Data kendaraan meliputi:
- Nama atau jenis kendaraan.
- Kapasitas maksimum berat (kg).
- Kapasitas ruang muat (m³).

Data barang meliputi:
- Nama dan kode barang.
- Jumlah barang.
- Berat per unit (kg).
- Panjang, lebar, dan tinggi barang (cm).

### 6.2 Kalkulasi Kapasitas Muatan

Sistem menghitung total berat dan total volume seluruh barang yang dipilih, kemudian membandingkannya dengan kapasitas kendaraan.

Hasil perhitungan menampilkan:
- Total berat muatan.
- Total volume muatan.
- Sisa kapasitas berat.
- Sisa kapasitas volume.
- Status kapasitas: aman atau melebihi batas.

Perhitungan volume barang menggunakan rumus:

\[
V_{barang} = \frac{P \times L \times T}{1.000.000}
\]

dengan panjang, lebar, dan tinggi dalam satuan sentimeter sehingga hasil volume dinyatakan dalam meter kubik (m³).

### 6.3 Rekomendasi Optimasi Muatan

Sistem memberikan rekomendasi barang yang dapat dimasukkan ke kendaraan berdasarkan batas kapasitas berat dan volume. Pengguna dapat melihat tingkat pemanfaatan kapasitas serta barang yang belum dapat dimuat.

Pada tahap awal, rekomendasi dapat menggunakan algoritma heuristik sederhana, misalnya memilih kombinasi barang berdasarkan prioritas dan rasio pemanfaatan kapasitas. Hasil rekomendasi menjadi alat bantu perencanaan dan tetap perlu disesuaikan dengan kondisi fisik penataan barang di kendaraan.

## 7. Alur Kerja Sistem

1. Pengguna memasukkan atau memilih data kendaraan.
2. Pengguna memasukkan atau memilih daftar barang yang akan dikirim.
3. Sistem menghitung total berat dan volume barang.
4. Sistem membandingkan kebutuhan muatan dengan kapasitas kendaraan.
5. Sistem menampilkan status kapasitas dan rekomendasi kombinasi muatan.
6. Pengguna menyimpan rencana muatan sebagai referensi proses pengiriman.

## 8. Gambaran Data yang Dikelola

| Entitas | Data utama |
|---|---|
| Kendaraan | ID, nama kendaraan, kapasitas berat, kapasitas volume |
| Barang | ID, kode, nama, berat per unit, panjang, lebar, tinggi |
| Rencana Muatan | ID, kendaraan, tanggal, total berat, total volume, status |
| Detail Muatan | ID rencana, barang, jumlah, berat, volume |

## 9. Teknologi dan Rencana Implementasi

Proyek direncanakan sebagai aplikasi mobile menggunakan **Flutter dan Dart**. Data dapat disimpan secara lokal pada tahap prototipe, kemudian dikembangkan menggunakan basis data terpusat apabila proyek membutuhkan akses banyak pengguna.

Pengembangan dapat dilakukan secara bertahap:
1. Membuat model data kendaraan, barang, dan rencana muatan.
2. Mengimplementasikan penyimpanan serta operasi tambah, baca, ubah, dan hapus.
3. Membuat kalkulasi berat dan volume muatan.
4. Mengembangkan algoritma rekomendasi kombinasi muatan.
5. Menguji hasil perhitungan menggunakan beberapa skenario kendaraan dan barang.

## 10. Batasan Proyek

1. Optimasi tahap awal mempertimbangkan kapasitas berat dan volume kendaraan.
2. Sistem belum menjamin susunan fisik barang yang paling optimal di dalam kendaraan.
3. Faktor seperti bentuk barang yang tidak beraturan, urutan bongkar, titik berat, keamanan barang, dan kompatibilitas barang dapat menjadi pengembangan lanjutan.
4. Rekomendasi sistem merupakan alat bantu perencanaan dan harus diverifikasi oleh petugas sebelum proses pemuatan.

## 11. Kontribusi Individu

Bagian yang saya kerjakan secara individu adalah mengidentifikasi permasalahan pemanfaatan kapasitas kendaraan dalam kegiatan distribusi, merumuskan kebutuhan pengguna, menyusun konsep CargoFit, serta menentukan tiga fitur utama dan gambaran alur kerja sistem.

---

**Catatan:** Rumusan ini merupakan rancangan awal calon proyek akhir dan dapat disesuaikan kembali berdasarkan hasil diskusi kelompok serta arahan dosen pengampu.
