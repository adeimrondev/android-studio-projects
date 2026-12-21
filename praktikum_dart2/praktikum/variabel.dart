void main() {
  // Variabel dan tipe data
  String nama = 'Ade Imron';
  int umur = 20;
  double ipk = 3.75;
  bool aktif = true;
  var kota = 'Kuningan'; // Tipe disimpulkan otomatis (String)

  // Konstanta
  final DateTime waktu = DateTime.now(); // Ditentukan saat runtime
  const double pi = 3.14159;             // Ditentukan saat kompilasi

  print('$nama, $umur, IPK $ipk, aktif: $aktif, kota: $kota');
  print('Waktu: $waktu | Pi: $pi');

  // Null Safety
  String? alamat; // boleh null
  print(alamat); // null
  print(alamat?.length); // null (aman)
  print(alamat ?? 'Belum diisi'); // nilai default

  alamat = 'JL. Tol Cipali';
  print(alamat.length); // aman setelah diisi

  // late: diisi kemudian, tidak boleh null saat dipakai
  late String hobi;
  hobi = 'Membaca';
  print(hobi);
}