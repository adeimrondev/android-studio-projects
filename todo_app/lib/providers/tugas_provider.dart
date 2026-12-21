import 'package:flutter/foundation.dart';
import '../models/tugas.dart';

enum FilterTugas { semua, aktif, selesai }

class TugasProvider extends ChangeNotifier {
  final List<Tugas> _daftar = [
    Tugas(
      id: '1',
      judul: 'Baca Modul 7 sampai selesai',
      prioritas: Prioritas.tinggi,
      tenggat: DateTime.now().subtract(const Duration(days: 1)), // Contoh lewat tenggat
    ),
    Tugas(
      id: '2',
      judul: 'Kerjakan Praktikum 4',
      prioritas: Prioritas.sedang,
      tenggat: DateTime.now().add(const Duration(days: 2)),
    ),
    Tugas(
      id: '3',
      judul: 'Kumpulkan laporan',
      prioritas: Prioritas.rendah,
    ),
  ];

  FilterTugas _filter = FilterTugas.semua;
  String _kataKunci = '';

  FilterTugas get filter => _filter;
  String get kataKunci => _kataKunci;

  List<Tugas> get tugasTampil {
    Iterable<Tugas> hasil = _daftar;

    // 1. Terapkan filter status
    hasil = switch (_filter) {
      FilterTugas.semua => hasil,
      FilterTugas.aktif => hasil.where((t) => !t.selesai),
      FilterTugas.selesai => hasil.where((t) => t.selesai),
    };

    // 2. Terapkan filter pencarian kata kunci
    if (_kataKunci.trim().isNotEmpty) {
      final query = _kataKunci.trim().toLowerCase();
      hasil = hasil.where((t) => t.judul.toLowerCase().contains(query));
    }

    return hasil.toList();
  }

  int get total => _daftar.length;
  int get jumlahAktif => _daftar.where((t) => !t.selesai).length;
  int get jumlahSelesai => _daftar.where((t) => t.selesai).length;
  double get persenSelesai => total == 0 ? 0 : jumlahSelesai / total;

  void setFilter(FilterTugas filterBaru) {
    if (_filter == filterBaru) return;
    _filter = filterBaru;
    notifyListeners();
  }

  void setKataKunci(String nilai) {
    if (_kataKunci == nilai) return;
    _kataKunci = nilai;
    notifyListeners();
  }

  void tambah(
      String judul, {
        Prioritas prioritas = Prioritas.sedang,
        DateTime? tenggat,
      }) {
    final bersih = judul.trim();
    if (bersih.isEmpty) return;

    _daftar.insert(
      0,
      Tugas(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        judul: bersih,
        prioritas: prioritas,
        tenggat: tenggat,
      ),
    );
    notifyListeners();
  }

  void ubahJudul(String id, String judulBaru) {
    final bersih = judulBaru.trim();
    if (bersih.isEmpty) return;

    final indeks = _daftar.indexWhere((t) => t.id == id);
    if (indeks == -1) return;

    _daftar[indeks].judul = bersih;
    notifyListeners();
  }

  void toggleSelesai(String id) {
    final indeks = _daftar.indexWhere((t) => t.id == id);
    if (indeks == -1) return;
    _daftar[indeks].selesai = !_daftar[indeks].selesai;
    notifyListeners();
  }

  void tandaiSemuaSelesai() {
    bool adaPerubahan = false;
    for (final tugas in _daftar) {
      if (!tugas.selesai) {
        tugas.selesai = true;
        adaPerubahan = true;
      }
    }
    if (adaPerubahan) {
      notifyListeners();
    }
  }

  (Tugas, int)? hapus(String id) {
    final indeks = _daftar.indexWhere((t) => t.id == id);
    if (indeks == -1) return null;
    final terhapus = _daftar.removeAt(indeks);
    notifyListeners();
    return (terhapus, indeks);
  }

  void sisipkan(int indeks, Tugas tugas) {
    _daftar.insert(indeks.clamp(0, _daftar.length), tugas);
    notifyListeners();
  }

  void hapusSelesai() {
    _daftar.removeWhere((t) => t.selesai);
    notifyListeners();
  }
}