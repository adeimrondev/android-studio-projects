import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/data_pendaftar.dart';
import '../validators.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _hpController = TextEditingController();
  final _sandiController = TextEditingController();
  final _konfirmasiController = TextEditingController();

  String? _prodiTerpilih;
  bool _sembunyikanSandi = true;
  bool _setuju = false;

  final List<String> _daftarProdi = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Desain Komunikasi Visual',
    'Manajemen Informatika',
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _hpController.dispose();
    _sandiController.dispose();
    _konfirmasiController.dispose();
    super.dispose();
  }

  void _daftar() {
    if (!_formKey.currentState!.validate()) return;

    if (!_setuju) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Anda harus menyetujui syarat dan ketentuan'),
        ),
      );
      return;
    }

    // Buat objek model DataPendaftar
    final data = DataPendaftar(
      nama: _namaController.text.trim(),
      email: _emailController.text.trim(),
      nomorHp: _hpController.text.trim(),
      prodi: _prodiTerpilih!,
    );

    // Navigasi ke halaman Ringkasan membawa objek DataPendaftar via extra
    context.push('/ringkasan', extra: data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _namaController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Nama lengkap',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) => Validators.wajib(v, 'Nama lengkap'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: Validators.email,
                    ),
                    const SizedBox(height: 16),
                    // Poin 1: Input Nomor HP
                    TextFormField(
                      controller: _hpController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Nomor HP',
                        hintText: '08xxxxxxxxxx',
                        prefixIcon: Icon(Icons.phone_android_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: Validators.nomorHp,
                    ),
                    const SizedBox(height: 16),
                    // Poin 2: Dropdown Program Studi (4 pilihan)
                    DropdownButtonFormField<String>(
                      initialValue: _prodiTerpilih,
                      decoration: const InputDecoration(
                        labelText: 'Program Studi',
                        prefixIcon: Icon(Icons.school_outlined),
                        border: OutlineInputBorder(),
                      ),
                      items: _daftarProdi.map((prodi) {
                        return DropdownMenuItem<String>(
                          value: prodi,
                          child: Text(prodi),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          _prodiTerpilih = val;
                        });
                      },
                      validator: (v) => v == null ? 'Program studi wajib dipilih' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _sandiController,
                      obscureText: _sembunyikanSandi,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'Kata sandi',
                        helperText: 'Minimal 8 karakter dan ada angka',
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _sembunyikanSandi
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () => setState(
                                () => _sembunyikanSandi = !_sembunyikanSandi,
                          ),
                        ),
                      ),
                      validator: Validators.kataSandi,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _konfirmasiController,
                      obscureText: _sembunyikanSandi,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        labelText: 'Konfirmasi kata sandi',
                        prefixIcon: Icon(Icons.lock_reset),
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) => Validators.konfirmasi(
                        v,
                        _sandiController.text,
                      ),
                    ),
                    const SizedBox(height: 8),
                    CheckboxListTile(
                      value: _setuju,
                      onChanged: (v) => setState(() => _setuju = v ?? false),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Saya menyetujui syarat dan ketentuan'),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _daftar,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text('Lanjut ke Ringkasan'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('Sudah punya akun? Masuk'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}