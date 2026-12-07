import 'dart:io';

/// Alias tipe agar deklarasi katalog lebih ringkas.
typedef Produk = ({String nama, String kategori, int harga});

/// Satu item pesanan yang valid (kode ada, jumlah > 0).
typedef ItemPesanan = ({String kode, Produk produk, int jumlah});

/// Memformat angka menjadi Rupiah, contoh: 100000 -> Rp100.000
String rupiah(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp$buf';
}

void main() {
  final Map<String, Produk> katalog = {
    'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
    'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
    'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
    'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
    'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
  };

  // TODO 1: katalog sebagai tabel rapi
  print('KATALOG TOKO');
  print('=' * 42);
  print('${'Kode'.padRight(6)}${'Nama'.padRight(25)}${'Harga'.padLeft(11)}');
  print('-' * 42);
  for (final e in katalog.entries) {
    print('${e.key.padRight(6)}'
        '${e.value.nama.padRight(25)}'
        '${rupiah(e.value.harga).padLeft(11)}');
  }
  print('=' * 42);

  stdout.write('Pesanan (contoh: P01x2, P03x1): ');
  final String input = stdin.readLineSync() ?? '';

  final List<ItemPesanan> valid = [];
  final List<String> ditolak = [];

  // TODO 2 & 3: pecah input, validasi kode & jumlah tanpa crash
  for (final bagian in input.split(',')) {
    final teks = bagian.trim();
    if (teks.isEmpty) continue;

    final potongan = teks.toLowerCase().split('x');
    if (potongan.length != 2) {
      ditolak.add('$teks (format harus KODExJUMLAH)');
      continue;
    }

    final kode = potongan[0].trim().toUpperCase();
    final int? jumlah = int.tryParse(potongan[1].trim());
    final Produk? produk = katalog[kode]; // Map selalu mengembalikan nullable

    if (produk == null) {
      ditolak.add('$teks (kode $kode tidak ada)');
    } else if (jumlah == null || jumlah <= 0) {
      ditolak.add('$teks (jumlah tidak valid)');
    } else {
      // Setelah pengecekan, produk & jumlah otomatis non-null (type promotion)
      valid.add((kode: kode, produk: produk, jumlah: jumlah));
    }
  }

  // TODO 4: subtotal dengan map, total dengan fold, diskon 10%
  final baris = valid
      .map((p) => (
            kode: p.kode,
            nama: p.produk.nama,
            kategori: p.produk.kategori,
            harga: p.produk.harga,
            jumlah: p.jumlah,
            subtotal: p.produk.harga * p.jumlah,
          ))
      .toList();

  final int total = baris.fold<int>(0, (sum, b) => sum + b.subtotal);
  final int diskon = total >= 100000 ? total ~/ 10 : 0;
  final int bayar = total - diskon;
  final Set<String> kategori = baris.map((b) => b.kategori).toSet();

  // TODO 5: cetak struk
  print('');
  print('STRUK BELANJA');
  print('=' * 42);
  if (baris.isEmpty) {
    print('Tidak ada item valid yang diproses.');
  } else {
    for (final b in baris) {
      print(b.nama);
      print('  ${b.jumlah} x ${rupiah(b.harga)}'.padRight(28) +
          rupiah(b.subtotal).padLeft(14));
    }
    print('-' * 42);
    print('${'Total'.padRight(28)}${rupiah(total).padLeft(14)}');
    print('${'Diskon 10%'.padRight(28)}${('-${rupiah(diskon)}').padLeft(14)}');
    print('${'Jumlah bayar'.padRight(28)}${rupiah(bayar).padLeft(14)}');
    print('=' * 42);
    print('Kategori dibeli : ${kategori.join(', ')}');
  }

  if (ditolak.isNotEmpty) {
    print('');
    print('Item ditolak:');
    for (final d in ditolak) {
      print('  - $d');
    }
  }
}