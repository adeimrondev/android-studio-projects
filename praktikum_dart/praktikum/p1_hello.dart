import 'dart:io';
void main() {
  print("Hallo, Dart");
  
  stdout.write("Masukkan nama Anda");
  String?nama=stdin.readLineSync();
  
  print("Selamat datang, $nama");