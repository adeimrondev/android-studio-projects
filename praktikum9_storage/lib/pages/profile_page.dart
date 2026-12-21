import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/profile_record.dart';
import '../services/db_service.dart';
import '../services/storage_service.dart';
import 'edit_profile_page.dart';
import 'history_page.dart';

class ProfilePage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const ProfilePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  ProfileRecord? _record;
  String _platformName = 'Android';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final record = await DbService.getLatestProfile();
    final fallbackName = await StorageService.getName();
    if (!mounted) return;
    setState(() {
      _platformName = Platform.isAndroid
          ? 'Android'
          : (Platform.isWindows ? 'Windows' : Platform.operatingSystem);
      _record = record ??
          (fallbackName.isNotEmpty
              ? ProfileRecord(
            name: fallbackName,
            email: '-',
            phone: '-',
            location: '-',
            imagePath: '',
            updatedAt: '-',
          )
              : null);
    });
  }

  Future<void> _openEdit() async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfilePage(initialRecord: _record),
      ),
    );
    if (updated == true) {
      await _loadProfile();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil tersimpan ke SQLite & riwayat')),
      );
    }
  }

  Future<void> _openHistory() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HistoryPage()),
    );
  }

  Future<void> _deleteAll() async {
    await DbService.clearAll();
    await StorageService.deleteName();
    if (!mounted) return;
    setState(() => _record = null);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data profil & riwayat dihapus')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = _record?.imagePath ?? '';
    final hasImage = imagePath.isNotEmpty && File(imagePath).existsSync();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            tooltip: widget.isDarkMode ? 'Light Mode' : 'Dark Mode',
            icon: Icon(
              widget.isDarkMode
                  ? CupertinoIcons.sun_max_fill
                  : CupertinoIcons.moon_fill,
            ),
          ),
          IconButton(
            onPressed: _openHistory,
            tooltip: 'Riwayat Data',
            icon: const Icon(CupertinoIcons.clock),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: hasImage ? FileImage(File(imagePath)) : null,
              child: !hasImage
                  ? const Icon(CupertinoIcons.person_fill, size: 55)
                  : null,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _openEdit,
                icon: const Icon(CupertinoIcons.pencil),
                label: const Text('Edit Profil'),
              ),
            ),
            const SizedBox(height: 16),
            _InfoTile(
              icon: CupertinoIcons.person,
              title: 'Nama Pengguna',
              value: _record?.name.isNotEmpty == true ? _record!.name : '-',
            ),
            _InfoTile(
              icon: CupertinoIcons.mail,
              title: 'Email',
              value: _record?.email.isNotEmpty == true ? _record!.email : '-',
            ),
            _InfoTile(
              icon: CupertinoIcons.phone,
              title: 'Nomor Telepon',
              value: _record?.phone.isNotEmpty == true ? _record!.phone : '-',
            ),
            _InfoTile(
              icon: CupertinoIcons.location_fill,
              title: 'Lokasi',
              value: _record?.location.isNotEmpty == true ? _record!.location : '-',
            ),
            _InfoTile(
              icon: CupertinoIcons.device_phone_portrait,
              title: 'Platform',
              value: _platformName,
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: _deleteAll,
              icon: const Icon(CupertinoIcons.trash),
              label: const Text('Hapus Data'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}