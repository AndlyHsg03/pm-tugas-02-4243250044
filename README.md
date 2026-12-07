# Tugas Rutin 2: Aplikasi Kasir Sederhana

## Identitas

- **Nama:** Andly Sofian Hasugian
- **NIM:** 4243250044
- **Kelas:** PSIK24C

## Menjalankan Program

Pastikan Dart sudah terpasang, lalu jalankan perintah berikut dari folder proyek:

```bash
dart run bin/kasir.dart
```

Masukkan pesanan menggunakan kode produk dan jumlah dengan format `KODExJUMLAH`. Pisahkan beberapa pesanan dengan koma, misalnya:

```text
P01x2, P03x1
```

## Tangkapan Layar

Tambahkan tangkapan layar terminal ke folder `screenshots` dengan nama berkas berikut.

### Skenario 1: Pesanan valid dan mendapat diskon

![Output pesanan valid](screenshots/skenario-valid.png)

Untuk skenario ini, masukkan `P01x2, P03x1`. Total belanja mencapai Rp100.000 sehingga struk menampilkan diskon 10%.

### Skenario 2: Pesanan dengan kode atau jumlah salah

![Output pesanan dengan item ditolak](screenshots/skenario-salah.png)

Untuk skenario ini, masukkan `P01x2, P99x1, P03xabc, P04x0`. Pesanan ini menampilkan item valid sekaligus contoh kode yang tidak ditemukan dan jumlah yang tidak valid.

## Penjelasan Program

Program menyimpan data produk dalam `Map<String, Produk>`. Setiap produk memiliki nama, kategori, dan harga. Tipe `Produk` serta `ItemPesanan` dibuat sebagai record agar data terkait dapat dikelompokkan dengan jelas.

Nilai yang tidak perlu diubah setelah dibuat, seperti hasil pembacaan input, katalog, daftar pesanan, dan hasil perhitungan, dideklarasikan dengan `final`. Kata kunci `var` digunakan untuk variabel penghitung pada proses pemformatan angka Rupiah karena nilainya bertambah selama perulangan. Program ini tidak memakai `const`, sebab data utama yang ditampilkan disimpan dalam katalog saat program berjalan.

Untuk menangani masukan, program memisahkan pesanan berdasarkan koma, lalu memeriksa apakah formatnya `KODExJUMLAH`. `int.tryParse` menghasilkan nilai nullable (`int?`), sehingga teks yang bukan angka bisa ditolak tanpa membuat program berhenti. Pencarian produk dari katalog juga dapat menghasilkan `null` (`Produk?`) jika kodenya tidak terdaftar. Program memeriksa hasil tersebut sebelum memasukkan pesanan ke daftar valid, dan mencatat pesanan yang bermasalah ke daftar item ditolak.

Subtotal setiap pesanan dihitung dengan `map`, kemudian seluruh subtotal dijumlahkan menggunakan `fold`. Jika total belanja minimal Rp100.000, diskon sebesar 10% diberikan. Setelah itu program menampilkan struk, jumlah yang harus dibayar, kategori produk yang dibeli, serta daftar item yang ditolak bila ada.

## Pernyataan Penggunaan AI

Saya menggunakan bantuan AI untuk menyusun draf README dan memahami cara kerja validasi input serta nilai nullable di Dart. Saya meninjau dan menyesuaikan penjelasan agar sesuai dengan program yang saya gunakan.