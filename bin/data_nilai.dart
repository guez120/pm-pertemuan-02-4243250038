void main() {
  print('=== PROGRAM DATA NILAI MAHASISWA ===');

  // List of Record: menyimpan nama dan nilai mahasiswa
  final mahasiswa = <({String nama, int nilai})>[
    (nama: 'Andi', nilai: 78),
    (nama: 'Budi', nilai: 92),
    (nama: 'Citra', nilai: 55),
    (nama: 'Dina', nilai: 64),
    (nama: 'Eko', nilai: 88),
    (nama: 'Fajar', nilai: 47),
  ];

  // Menampilkan seluruh data mahasiswa
  print('\nDAFTAR NILAI');
  print('Nama'.padRight(15) + 'Nilai'.padLeft(8));
  print('-' * 23);

  for (final m in mahasiswa) {
    print(m.nama.padRight(15) + m.nilai.toString().padLeft(8));
  }

  // where: menyaring mahasiswa dengan nilai minimal 60
  final lulus = mahasiswa.where((m) => m.nilai >= 60).toList();

  print('\nMAHASISWA LULUS');
  for (final m in lulus) {
    print('${m.nama}: ${m.nilai}');
  }

  // map: mengambil nama mahasiswa yang lulus
  final namaLulus = lulus.map((m) => m.nama).toList();
  print('\nNama mahasiswa lulus: $namaLulus');

  // fold: menghitung total seluruh nilai
  final totalNilai = mahasiswa.fold<int>(0, (total, m) => total + m.nilai);

  // reduce: mencari nilai tertinggi
  final nilaiTertinggi = mahasiswa
      .map((m) => m.nilai)
      .reduce((a, b) => a > b ? a : b);

  final rataRata = totalNilai / mahasiswa.length;

  print('\nSTATISTIK NILAI');
  print('Jumlah mahasiswa: ${mahasiswa.length}');
  print('Total nilai: $totalNilai');
  print('Rata-rata: ${rataRata.toStringAsFixed(2)}');
  print('Nilai tertinggi: $nilaiTertinggi');
}
