Future<String> ambilData() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'Data berhasil diambil';
}

Future<int> bagi(int a, int b) async {
  if (b == 0) throw Exception('Pembagi tidak boleh nol');
  return a ~/ b;
}

Future<void> tugas(String nama, int detik) async {
  await Future.delayed(Duration(seconds: detik));
  print('Tugas $nama selesai');
}

void main() async {
  // 1. Tanpa await: urutan cetak berbeda
  print('A. Mulai');
  ambilData().then((v) => print('B. $v (via then)'));
  print('C. Baris ini tercetak lebih dulu');

  // 2. Dengan await: berurutan
  await Future.delayed(const Duration(seconds: 3));
  String hasil = await ambilData();
  print('D. $hasil');

  // 3. Penanganan error
  try {
    print(await bagi(10, 2));
    print(await bagi(10, 0));
  } catch (e) {
    print('Terjadi error: $e');
  } finally {
    print('Blok finally selalu dijalankan');
  }

  // 4. Menjalankan beberapa Future bersamaan
  var waktuMulai = DateTime.now();
  await Future.wait([tugas('X', 2), tugas('Y', 3)]);
  var durasi = DateTime.now().difference(waktuMulai).inSeconds;
  print('Total waktu: $durasi detik (bukan 5)');
}