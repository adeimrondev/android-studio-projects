import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/profile_record.dart';
import '../services/db_service.dart';
import '../services/storage_service.dart';

class EditProfilePage extends StatefulWidget {
  final ProfileRecord? initialRecord;

  const EditProfilePage({super.key, this.initialRecord});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _locationController;

  String _imagePath = '';
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final r = widget.initialRecord;
    _nameController = TextEditingController(text: r?.name ?? '');
    _emailController = TextEditingController(text: r?.email ?? '');
    _phoneController = TextEditingController(text: r?.phone ?? '');
    _locationController = TextEditingController(
      text: (r?.location.isNotEmpty ?? false)
          ? r!.location
          : 'Cikijing, Majalengka',
    );
    _imagePath = r?.imagePath ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 80);
    if (picked == null) return;

    final dir = await getApplicationDocumentsDirectory();
    final ext = p.extension(picked.path);
    final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}$ext';
    final savedFile = await File(picked.path).copy(p.join(dir.path, fileName));

    if (!mounted) return;
    setState(() {
      _imagePath = savedFile.path;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final name = _nameController.text.trim();
    final now = DateTime.now().toIso8601String().replaceFirst('T', ' ').substring(0, 16);

    final record = ProfileRecord(
      name: name,
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      location: _locationController.text.trim(),
      imagePath: _imagePath,
      updatedAt: now,
    );

    await DbService.saveProfileAndHistory(record);
    await StorageService.saveName(name);

    if (!mounted) return;
    setState(() => _isSaving = false);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = _imagePath.isNotEmpty && File(_imagePath).existsSync();

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CircleAvatar(
                radius: 56,
                backgroundImage: hasImage ? FileImage(File(_imagePath)) : null,
                child: !hasImage
                    ? const Icon(CupertinoIcons.person_fill, size: 50)
                    : null,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _pickPhoto(ImageSource.camera),
                    icon: const Icon(CupertinoIcons.camera),
                    label: const Text('Kamera'),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    onPressed: () => _pickPhoto(ImageSource.gallery),
                    icon: const Icon(CupertinoIcons.photo),
                    label: const Text('Galeri'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pengguna',
                  prefixIcon: Icon(CupertinoIcons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Pengguna',
                  prefixIcon: Icon(CupertinoIcons.mail),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Nomor Telepon',
                  prefixIcon: Icon(CupertinoIcons.phone),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: 'Lokasi Pengguna',
                  prefixIcon: const Icon(CupertinoIcons.location),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: 'Isi preset Kuningan',
                    icon: const Icon(CupertinoIcons.map_pin_ellipse),
                    onPressed: () {
                      _locationController.text = 'Kuningan, Jawa Barat';
                    },
                  ),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _save,
                  icon: const Icon(CupertinoIcons.checkmark_circle),
                  label: Text(_isSaving ? 'Menyimpan...' : 'Simpan ke SQLite'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}