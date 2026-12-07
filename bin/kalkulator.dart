import 'dart:io';

void main() {
  print('=== PROGRAM KALKULATOR ===');

  stdout.write('Masukkan angka pertama: ');
  double? angka1 = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Masukkan operator (+, -, *, /): ');
  String operator = stdin.readLineSync() ?? '';

  stdout.write('Masukkan angka kedua: ');
  double? angka2 = double.tryParse(stdin.readLineSync() ?? '');

  if (angka1 == null || angka2 == null) {
    print('Error: Input harus berupa angka!');
    return;
  }

  double hasil;

  switch (operator) {
    case '+':
      hasil = angka1 + angka2;
      break;
    case '-':
      hasil = angka1 - angka2;
      break;
    case '*':
      hasil = angka1 * angka2;
      break;
    case '/':
      if (angka2 == 0) {
        print('Error: Tidak dapat membagi dengan nol!');
        return;
      }
      hasil = angka1 / angka2;
      break;
    default:
      print('Operator tidak valid!');
      return;
  }

  print('Hasil: $hasil');
}
