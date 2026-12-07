
# Tugas Rutin 2 - Pemrograman Mobile

## Identitas Mahasiswa

- Nama: Guez Rade Nainggolan
- NIM: 4243250038
- Kelas: PSIK 2024 D
- Mata Kuliah: Pemrograman Mobile

## Deskripsi Program

Program Kasir Console dibuat menggunakan bahasa pemrograman Dart. Program ini menyediakan katalog produk, menerima pesanan pelanggan, menghitung total belanja, memberikan diskon, dan menampilkan struk pembayaran.

## Fitur Program

1. Menampilkan katalog minimal lima produk.
2. Menerima input pesanan dalam satu baris.
3. Memvalidasi kode produk dan jumlah pembelian.
4. Menghitung subtotal dan total pembayaran.
5. Memberikan diskon 10% untuk pembelian minimal Rp100.000.
6. Menampilkan kategori produk yang dibeli.
7. Mencatat pesanan yang ditolak.

## Screenshot Pengujian

### 1. Pesanan Valid

![Pesanan Valid](screenshots/pesanan-valid.png)

### 2. Pesanan dengan Kode Tidak Valid

![Pesanan Tidak Valid](screenshots/pesanan-tidak-valid.png)

## Penjelasan Konsep Dart

Dalam program ini, `var` digunakan ketika tipe data dapat disimpulkan secara otomatis oleh Dart. `final` digunakan untuk variabel yang nilainya hanya ditetapkan satu kali, seperti katalog dan daftar pesanan. Sementara itu, `const` digunakan untuk nilai konstan yang sudah diketahui sebelum program dijalankan. Ketiga konsep tersebut membantu mengatur penggunaan variabel agar lebih terstruktur.

Null safety digunakan untuk mencegah kesalahan akibat nilai null. Contohnya, `stdin.readLineSync() ?? ''` memastikan input tetap memiliki nilai berupa string kosong jika tidak ada masukan. Selain itu, `int.tryParse()` digunakan untuk mengubah jumlah pesanan menjadi bilangan bulat tanpa menyebabkan program berhenti ketika pengguna memasukkan karakter yang tidak sesuai. Pemeriksaan kode produk dan jumlah juga dilakukan sebelum data diproses.

## Analisis Program

Program diperiksa menggunakan perintah `dart analyze` dan diuji dengan pesanan valid serta pesanan yang mengandung kode produk tidak valid.

## Penggunaan AI

ChatGPT digunakan sebagai alat bantu dalam memahami materi Dart, menyusun kode program, dan melakukan pengujian. Kode dipelajari dan dijalankan kembali secara mandiri.
