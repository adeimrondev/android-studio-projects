enum Prioritas { rendah, sedang, tinggi }

class Tugas {
  final String id;
  String judul;
  bool selesai;
  final DateTime dibuatPada;
  Prioritas prioritas;
  DateTime? tenggat;

  Tugas({
    required this.id,
    required this.judul,
    this.selesai = false,
    DateTime? dibuatPada,
    this.prioritas = Prioritas.sedang,
    this.tenggat,
  }) : dibuatPada = dibuatPada ?? DateTime.now();

  bool get lewatTenggat {
    if (tenggat == null || selesai) return false;
    final hariIni = DateTime.now();
    final tanggalHariIni = DateTime(hariIni.year, hariIni.month, hariIni.day);
    final tanggalTenggat = DateTime(tenggat!.year, tenggat!.month, tenggat!.day);
    return tanggalTenggat.isBefore(tanggalHariIni);
  }
}