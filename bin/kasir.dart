import 'dart:io';

void main() {
  // Katalog produk menggunakan Map dan Record
  final katalog = <String, ({String nama, int harga, String kategori})>{
    'P01': (nama: 'Kopi Sidikalang 250 g', harga: 90000, kategori: 'Minuman'),
    'P02': (nama: 'Teh Tarik', harga: 15000, kategori: 'Minuman'),
    'P03': (nama: 'Bika Ambon', harga: 50000, kategori: 'Makanan'),
    'P04': (nama: 'Keripik Singkong', harga: 20000, kategori: 'Makanan'),
    'P05': (nama: 'Bolu Meranti', harga: 80000, kategori: 'Kue'),
  };

  print('==========================================');
  print('             APLIKASI KASIR');
  print('==========================================');

  // Menampilkan katalog
  print('\nDAFTAR PRODUK');
  print('Kode'.padRight(8) + 'Nama Produk'.padRight(25) + 'Harga'.padLeft(12));
  print('-' * 45);

  for (final produk in katalog.entries) {
    print(
      produk.key.padRight(8) +
          produk.value.nama.padRight(25) +
          produk.value.harga.toString().padLeft(12),
    );
  }

  // Input pesanan
  print('\nMasukkan pesanan.');
  print('Contoh: P01x2, P05x1, P09x3');
  stdout.write('Pesanan: ');

  final input = stdin.readLineSync() ?? '';

  final daftarPesanan = input.split(',');
  final daftarItem =
      <
        ({
          String kode,
          String nama,
          int harga,
          int jumlah,
          String kategori,
          int subtotal,
        })
      >[];
  final itemDitolak = <String>[];
  final kategoriDibeli = <String>{};

  // Memproses setiap pesanan
  for (final pesanan in daftarPesanan) {
    final bagian = pesanan.trim().split('x');

    if (bagian.length != 2) {
      itemDitolak.add(pesanan.trim());
      continue;
    }

    final kode = bagian[0].trim().toUpperCase();
    final jumlah = int.tryParse(bagian[1].trim());

    if (!katalog.containsKey(kode) || jumlah == null || jumlah <= 0) {
      itemDitolak.add(pesanan.trim());
      continue;
    }

    final produk = katalog[kode];

    if (produk == null) {
      itemDitolak.add(pesanan.trim());
      continue;
    }

    final subtotal = produk.harga * jumlah;

    daftarItem.add((
      kode: kode,
      nama: produk.nama,
      harga: produk.harga,
      jumlah: jumlah,
      kategori: produk.kategori,
      subtotal: subtotal,
    ));

    kategoriDibeli.add(produk.kategori);
  }

  // Menghitung total menggunakan fold
  final total = daftarItem.fold<int>(
    0,
    (jumlahTotal, item) => jumlahTotal + item.subtotal,
  );

  final diskon = total >= 100000 ? (total * 0.10).round() : 0;
  final totalBayar = total - diskon;

  // Menampilkan struk
  print('\n==========================================');
  print('                STRUK KASIR');
  print('==========================================');

  if (daftarItem.isEmpty) {
    print('Belum ada produk yang berhasil dibeli.');
  }

  for (final item in daftarItem) {
    print(item.nama);
    print('${item.jumlah} x Rp${item.harga} = Rp${item.subtotal}');
  }

  print('-' * 42);
  print('Total Belanja : Rp$total');
  print('Diskon        : Rp$diskon');
  print('Total Bayar   : Rp$totalBayar');

  print('\nKategori Produk Dibeli:');
  print(kategoriDibeli);

  if (itemDitolak.isNotEmpty) {
    print('\nPesanan Ditolak:');
    for (final item in itemDitolak) {
      print('- $item');
    }
  }

  print('\n==========================================');
  print('          TERIMA KASIH');
  print('==========================================');
}
