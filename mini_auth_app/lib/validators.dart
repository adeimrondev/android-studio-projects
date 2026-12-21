class Validators {
  /// Kolom wajib diisi
  static String? wajib(String? value, [String label = 'Kolom ini']) {
    if (value == null || value.trim().isEmpty) {
      return '$label wajib diisi';
    }
    return null;
  }

  /// Format email sederhana
  static String? email(String? value) {
    final kosong = wajib(value, 'Email');
    if (kosong != null) return kosong;

    final pola = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$');
    if (!pola.hasMatch(value!.trim())) {
      return 'Format email tidak valid';
    }
    return null;
  }

  /// Validasi Nomor HP: hanya angka, 10-13 digit, diawali 08
  static String? nomorHp(String? value) {
    final kosong = wajib(value, 'Nomor HP');
    if (kosong != null) return kosong;

    final pola = RegExp(r'^08[0-9]{8,11}$');
    if (!pola.hasMatch(value!.trim())) {
      return 'Nomor HP harus diawali 08 dan berjumlah 10-13 digit angka';
    }
    return null;
  }

  /// Minimal 8 karakter dan mengandung angka
  static String? kataSandi(String? value) {
    final kosong = wajib(value, 'Kata sandi');
    if (kosong != null) return kosong;

    if (value!.length < 8) {
      return 'Kata sandi minimal 8 karakter';
    }
    if (!RegExp(r'\d').hasMatch(value)) {
      return 'Kata sandi harus mengandung minimal 1 angka';
    }
    return null;
  }

  /// Konfirmasi harus sama dengan kata sandi
  static String? konfirmasi(String? value, String sandiAsli) {
    final kosong = wajib(value, 'Konfirmasi kata sandi');
    if (kosong != null) return kosong;

    if (value != sandiAsli) {
      return 'Konfirmasi kata sandi tidak cocok';
    }
    return null;
  }
}