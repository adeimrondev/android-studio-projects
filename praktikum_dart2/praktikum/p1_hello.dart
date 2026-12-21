import 'dart:io';

void main() {
  print('Hallo, Dart');

  // Input Nama
  stdout.write('Masukkan nama Anda: ');
  String? nama= stdin.readLineSync();

  // Tambahkan input NIM
  stdout.write('Masukkan NIM Anda: ');
  String? nim= stdin.readLineSync();

  // Tambahkan input NIM
  stdout.write('Masukkan program studi Anda: ');
  String? prodi= stdin.readLineSync();

  // Ubah Print menggunkan interpolasi ${nama.toUpperCase()}
  print('\n=== Data Mahasiswa ===');
  print('Selamat datang, ${nama?.toUpperCase()}');
  print('NIM          ; $nim');
  print('Program Studi          ; $prodi');
}