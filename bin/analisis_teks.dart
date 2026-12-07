import 'dart:io';

void main() {
  print('=== PROGRAM ANALISIS TEKS ===');

  stdout.write('Masukkan sebuah kalimat: ');
  final teks = stdin.readLineSync() ?? '';

  if (teks.trim().isEmpty) {
    print('Teks tidak boleh kosong!');
    return;
  }

  // Memecah kalimat menjadi daftar kata
  final kata = teks.trim().split(RegExp(r'\s+'));

  // Menghitung jumlah kata
  print('\nJumlah kata: ${kata.length}');

  // Membalik urutan karakter
  final teksTerbalik = teks.split('').reversed.join();
  print('Teks terbalik: $teksTerbalik');

  // Memeriksa apakah kalimat merupakan palindrom
  final bersih = teks.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  final balikBersih = bersih.split('').reversed.join();

  if (bersih == balikBersih) {
    print('Palindrom: Ya');
  } else {
    print('Palindrom: Tidak');
  }

  // Set menyimpan kata unik tanpa duplikat
  final kataUnik = kata.map((k) => k.toLowerCase()).toSet();
  print('Kata unik: $kataUnik');

  // Map menghitung frekuensi setiap kata
  final frekuensi = <String, int>{};

  for (final k in kata) {
    final kunci = k.toLowerCase();
    frekuensi[kunci] = (frekuensi[kunci] ?? 0) + 1;
  }

  print('\nFrekuensi kata:');
  for (final entri in frekuensi.entries) {
    print('${entri.key}: ${entri.value}');
  }
}
