import 'dart:io';

void main() {
  stdout.write('Masukkan berat badan (kg): ');
  double berat = double.parse(stdin.readLineSync()!);

  stdout.write('Masukkan tinggi badan (cm): ');
  double tinggi = double.parse(stdin.readLineSync()!) / 100;

  double bmi = berat / (tinggi * tinggi);

  print('\nNilai BMI: ${bmi.toStringAsFixed(2)}');

  if (bmi < 18.5) {
    print('Kategori: Kurus');
  } else if (bmi < 25) {
    print('Kategori: Normal');
  } else {
    print('Kategori: Gemuk');
  }
}