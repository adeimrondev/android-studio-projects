import 'dart:async';
import 'dart:io';

// -------------------------------------------------------------
// 1. Class Buku dengan Enkapsulasi
// -------------------------------------------------------------
class Buku {
  final String id;
  final String judul;
  final String penulis;
  bool _dipinjam;

  Buku({
    required this.id,
    required this.judul,
    required this.penulis,
    bool dipinjam = false,
  }) : _dipinjam = dipinjam;

  // Getter & Setter
  bool get dipinjam => _dipinjam;

  void pinjam() {
    _dipinjam = true;
  }

  void kembalikan() {
    _dipinjam = false;
  }

  @override
  String toString() {
    final status = _dipinjam ? 'Dipinjam' : 'Tersedia';
    return '[$id] $judul - $penulis ($status)';
  }
}

// -------------------------------------------------------------
// 2. Abstract Class Anggota & Turunan (Polymorphism)
// -------------------------------------------------------------
abstract class Anggota {
  final String id;
  final String nama;
  final List<Buku> bukuDipinjam = [];

  Anggota({required this.id, required this.nama});

  int get batasPinjam; // Batas pinjam berbeda per peran

  bool bolehPinjam() => bukuDipinjam.length < batasPinjam;

  String get peran;
}

class Mahasiswa extends Anggota {
  Mahasiswa({required super.id, required super.nama});

  @override
  int get batasPinjam => 2; // Batas maksimal mahasiswa

  @override
  String get peran => 'Mahasiswa';
}

class Dosen extends Anggota {
  Dosen({required super.id, required super.nama});

  @override
  int get batasPinjam => 5; // Batas maksimal dosen

  @override
  String get peran => 'Dosen';
}

// -------------------------------------------------------------
// 3. Interface BukuRepository & Implementasi (Future + Jeda)
// -------------------------------------------------------------
abstract class BukuRepository {
  Future<List<Buku>> ambilSemuaBuku();
  Future<Buku?> cariBuku(String id);
  Future<void> tambahBuku(Buku buku);
}

class MemoryBukuRepository implements BukuRepository {
  final List<Buku> _daftarBuku = [];

  @override
  Future<List<Buku>> ambilSemuaBuku() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_daftarBuku);
  }

  @override
  Future<Buku?> cariBuku(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _daftarBuku.firstWhere((b) => b.id.toLowerCase() == id.toLowerCase());
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> tambahBuku(Buku buku) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _daftarBuku.add(buku);
  }
}

// -------------------------------------------------------------
// 4. Layanan Perpustakaan & Custom Exception
// -------------------------------------------------------------
class PerpustakaanException implements Exception {
  final String pesan;
  PerpustakaanException(this.pesan);

  @override
  String toString() => pesan;
}

class PerpustakaanService {
  final BukuRepository repo;

  PerpustakaanService(this.repo);

  Future<void> pinjamBuku(Anggota anggota, String idBuku) async {
    if (!anggota.bolehPinjam()) {
      throw PerpustakaanException(
        'Gagal: ${anggota.nama} (${anggota.peran}) sudah mencapai batas pinjam (${anggota.batasPinjam} buku).',
      );
    }

    final buku = await repo.cariBuku(idBuku);
    if (buku == null) {
      throw PerpustakaanException('Gagal: Buku dengan ID "$idBuku" tidak ditemukan.');
    }

    if (buku.dipinjam) {
      throw PerpustakaanException('Gagal: Buku "${buku.judul}" sedang dipinjam.');
    }

    buku.pinjam();
    anggota.bukuDipinjam.add(buku);
    print('Berhasil: "${buku.judul}" berhasil dipinjam oleh ${anggota.nama}.');
  }

  Future<void> kembalikanBuku(Anggota anggota, String idBuku) async {
    final buku = await repo.cariBuku(idBuku);
    if (buku == null) {
      throw PerpustakaanException('Gagal: Buku dengan ID "$idBuku" tidak ditemukan.');
    }

    if (!anggota.bukuDipinjam.any((b) => b.id == buku.id)) {
      throw PerpustakaanException('Gagal: ${anggota.nama} tidak sedang meminjam buku ini.');
    }

    buku.kembalikan();
    anggota.bukuDipinjam.removeWhere((b) => b.id == buku.id);
    print('Berhasil: "${buku.judul}" telah dikembalikan.');
  }
}

// -------------------------------------------------------------
// 5. Stream Progres Impor 5 Data Buku Awal
// -------------------------------------------------------------
Stream<String> imporDataBukuAwal(BukuRepository repo) async* {
  final dataAwal = [
    Buku(id: 'B01', judul: 'Pemrograman Dart Dasar', penulis: 'Eko Kurniawan'),
    Buku(id: 'B02', judul: 'Membangun Aplikasi Flutter', penulis: 'Wahyu Hidayat'),
    Buku(id: 'B03', judul: 'Struktur Data & Algoritma', penulis: 'Rinaldi Munir'),
    Buku(id: 'B04', judul: 'Clean Code', penulis: 'Robert C. Martin'),
    Buku(id: 'B05', judul: 'Rekayasa Perangkat Lunak', penulis: 'Roger Pressman'),
  ];

  for (int i = 0; i < dataAwal.length; i++) {
    await Future.delayed(const Duration(milliseconds: 350));
    await repo.tambahBuku(dataAwal[i]);
    yield 'Mengimpor buku (${i + 1}/${dataAwal.length}): ${dataAwal[i].judul}';
  }
}

// -------------------------------------------------------------
// 6. Menu Interaktif (stdin)
// -------------------------------------------------------------
void main() async {
  final repo = MemoryBukuRepository();
  final service = PerpustakaanService(repo);

  print('=== SISTEM PERPUSTAKAAN SEDERHANA ===');
  print('Memulai proses inisialisasi database buku...');

  // Menjalankan Stream Impor Buku
  await for (final status in imporDataBukuAwal(repo)) {
    print('  [STREAM] $status');
  }
  print('Inisialisasi selesai!\n');

  // Contoh data anggota
  final anggotaList = [
    Mahasiswa(id: 'M01', nama: 'Budi (Mahasiswa - Maks 2)'),
    Dosen(id: 'D01', nama: 'Dr. Siti (Dosen - Maks 5)'),
  ];

  var anggotaAktif = anggotaList[0];

  while (true) {
    print('\n=======================================');
    print('Anggota Aktif: ${anggotaAktif.nama} [Buku dipinjam: ${anggotaAktif.bukuDipinjam.length}/${anggotaAktif.batasPinjam}]');
    print('1. Lihat Daftar Buku');
    print('2. Pinjam Buku');
    print('3. Kembalikan Buku');
    print('4. Lihat Buku yang Sedang Dipinjam');
    print('5. Ganti Anggota Aktif');
    print('0. Keluar');
    stdout.write('Pilih menu (0-5): ');

    final input = stdin.readLineSync();

    switch (input) {
      case '1':
        print('\n--- DAFTAR KOLEKSI BUKU ---');
        final bukuList = await repo.ambilSemuaBuku();
        for (var b in bukuList) {
          print(b);
        }
        break;

      case '2':
        stdout.write('\nMasukkan ID Buku yang ingin dipinjam (contoh: B01): ');
        final idPinjam = stdin.readLineSync() ?? '';
        try {
          await service.pinjamBuku(anggotaAktif, idPinjam.trim());
        } on PerpustakaanException catch (e) {
          print('Peringatan: $e');
        } catch (e) {
          print('Terjadi kesalahan sistem: $e');
        }
        break;

      case '3':
        stdout.write('\nMasukkan ID Buku yang ingin dikembalikan (contoh: B01): ');
        final idKembali = stdin.readLineSync() ?? '';
        try {
          await service.kembalikanBuku(anggotaAktif, idKembali.trim());
        } on PerpustakaanException catch (e) {
          print('Peringatan: $e');
        } catch (e) {
          print('Terjadi kesalahan sistem: $e');
        }
        break;

      case '4':
        print('\n--- BUKU DIPINJAM OLEH ${anggotaAktif.nama.toUpperCase()} ---');
        if (anggotaAktif.bukuDipinjam.isEmpty) {
          print('Belum ada buku yang dipinjam.');
        } else {
          for (var b in anggotaAktif.bukuDipinjam) {
            print('- [${b.id}] ${b.judul}');
          }
        }
        break;

      case '5':
        print('\nPilih Anggota:');
        for (int i = 0; i < anggotaList.length; i++) {
          print('${i + 1}. ${anggotaList[i].nama}');
        }
        stdout.write('Pilihan: ');
        final pilihanAnggota = stdin.readLineSync();
        final idx = int.tryParse(pilihanAnggota ?? '') ?? 0;
        if (idx >= 1 && idx <= anggotaList.length) {
          anggotaAktif = anggotaList[idx - 1];
          print('Berhasil beralih ke: ${anggotaAktif.nama}');
        } else {
          print('Pilihan tidak valid.');
        }
        break;

      case '0':
        print('Terima kasih telah menggunakan sistem perpustakaan.');
        exit(0);

      default:
        print('Pilihan menu tidak valid. Silakan coba lagi.');
    }
  }
}