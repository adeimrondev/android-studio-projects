// Abstract class: tidak bisa diinstansiasi
abstract class Pengguna {
  final String nama;
  Pengguna(this.nama);

  String peran(); // wajib di-override
  void info() => print('$nama - ${peran()}');
}

// Mixin: kemampuan tambahan yang bisa dipakai banyak class
mixin Login {
  bool _masuk = false;

  void login() {
    _masuk = true;
    print('Login berhasil');
  }

  bool get sudahLogin => _masuk;
}

// Interface (setiap class di Dart bisa jadi interface)
abstract class Notifikasi {
  void kirim(String pesan);
}

// Inheritance
class Dosen extends Pengguna with Login {
  final String nidn;
  Dosen(super.nama, this.nidn);

  @override
  String peran() => 'Dosen';
}

class Mahasiswa extends Pengguna with Login implements Notifikasi {
  Mahasiswa(super.nama);

  @override
  String peran() => 'Mahasiswa';

  @override
  void kirim(String pesan) => print('Notifikasi untuk $nama: $pesan');

  @override
  void info() {
    super.info(); // memanggil method induk
    print('(status mahasiswa aktif)');
  }
}

void main() {
  List<Pengguna> daftar = [
    Dosen('Dr. Andi', '0412345'),
    Mahasiswa('Budi'),
  ];

  // Polymorphism: satu pemanggilan, perilaku berbeda
  for (var p in daftar) {
    p.info();
  }

  var mhs = Mahasiswa('Siti');
  mhs.login();
  print('Sudah login: ${mhs.sudahLogin}');
  mhs.kirim('Jadwal praktikum diubah');

  // Pengecekan tipe
  for (var p in daftar) {
    if (p is Dosen) {
      print('${p.nama} memiliki NIDN ${p.nidn}');
    }
  }
}