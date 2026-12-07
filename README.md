
# Tugas Rutin 2 - Pemrograman Mobile

## Identitas Mahasiswa

- Nama: Guez Rade Nainggolan
- NIM: 4243250038
- Kelas: PSIK 2024 D
- Mata Kuliah: Pemrograman Mobile

## Deskripsi Program

Program Kasir Console dibuat menggunakan bahasa pemrograman Dart. Program ini digunakan untuk menampilkan katalog produk, menerima pesanan pelanggan, menghitung total belanja, memberikan diskon, dan menampilkan struk pembayaran.

## Fitur Program

1. Menampilkan katalog minimal lima produk.
2. Menerima input pesanan dalam satu baris.
3. Memvalidasi kode produk dan jumlah pembelian.
4. Menghitung subtotal setiap produk dan total pembayaran.
5. Memberikan diskon 10% untuk pembelian minimal Rp100.000.
6. Menampilkan kategori produk yang dibeli menggunakan Set.
7. Mencatat pesanan yang ditolak karena kode atau jumlah tidak valid.
8. Menampilkan struk pembayaran.

## Screenshot Pengujian

### 1. Pengujian Pesanan Valid

Pesanan yang dimasukkan:

`P01x2, P05x1`

Hasil pengujian menunjukkan bahwa kedua produk berhasil diproses dan diskon diberikan karena total belanja mencapai Rp100.000.

![Screenshot Pesanan Valid](screenshots/Screenshot%202026-12-07%20173544.png)

### 2. Pengujian Pesanan Tidak Valid

Pesanan yang dimasukkan:

`P01x2, P05x1, P09x3`

Hasil pengujian menunjukkan bahwa produk P01 dan P05 berhasil diproses, sedangkan P09 ditolak karena kode produk tidak tersedia dalam katalog.

![Screenshot Pesanan Tidak Valid](screenshots/Screenshot%202026-12-07%20173603.png)

## Penjelasan Konsep Dart

Dalam program ini, `var` digunakan ketika tipe data dapat disimpulkan secara otomatis oleh Dart. `final` digunakan untuk variabel yang nilainya hanya ditetapkan satu kali, seperti katalog dan daftar pesanan. Sementara itu, `const` digunakan untuk nilai konstan yang sudah diketahui sebelum program dijalankan.

Null safety digunakan untuk mencegah kesalahan akibat nilai null. Contohnya, `stdin.readLineSync() ?? ''` memastikan input tetap memiliki nilai berupa string kosong jika tidak ada masukan. Selain itu, `int.tryParse()` digunakan untuk mengubah jumlah pesanan menjadi bilangan bulat tanpa menyebabkan program berhenti ketika pengguna memasukkan karakter yang tidak sesuai. Pemeriksaan kode produk dan jumlah juga dilakukan sebelum data diproses.

## Analisis Program

Program diperiksa menggunakan perintah `dart analyze` untuk memastikan tidak terdapat masalah pada kode. Pengujian dilakukan menggunakan dua skenario, yaitu pesanan valid dan pesanan yang mengandung kode produk tidak valid. Kedua pengujian digunakan untuk memastikan program dapat menghitung pembayaran dan menangani kesalahan input dengan baik.

## Struktur Folder

- `bin/kasir.dart`: Program utama aplikasi kasir.
- `bin/kalkulator.dart`: Program latihan kalkulator.
- `bin/analisis_teks.dart`: Program latihan analisis teks.
- `bin/data_nilai.dart`: Program latihan pengolahan data nilai.
- `screenshots/`: Folder bukti hasil pengujian program.
- `README.md`: Dokumentasi proyek.
- `pubspec.yaml`: Konfigurasi proyek Dart.

## Penggunaan AI

ChatGPT digunakan sebagai alat bantu dalam memahami materi Dart, menyusun kode program, memperbaiki kesalahan, dan melakukan pengujian. Kode program dipelajari dan dijalankan kembali secara mandiri.
