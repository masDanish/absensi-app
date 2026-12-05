import 'dart:async';

import 'package:flutter/material.dart';

import '../models/absensi.dart';
import '../services/absensi_service.dart';
import '../services/location_service.dart';
import '../widgets/riwayat_list.dart';

class AbsensiPage extends StatefulWidget {
  const AbsensiPage({super.key});

  @override
  State<AbsensiPage> createState() => _AbsensiPageState();
}

class _AbsensiPageState extends State<AbsensiPage> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _nip = TextEditingController();
  final _location = LocationService();
  final _service = AbsensiService();
  late final Stream<List<Absensi>> _riwayat = _service.riwayat();

  bool _loading = false;
  String _koordinat = 'Belum diambil';

  @override
  void dispose() {
    _nama.dispose();
    _nip.dispose();
    super.dispose();
  }

  Future<void> _absen(String jenis) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      final pos = await _location.getPosition();
      if (!mounted) return;
      setState(() {
        _koordinat = 'Lat: ${pos.latitude}\nLong: ${pos.longitude}';
      });

      await _service
          .simpan(Absensi(
            nama: _nama.text.trim(),
            nip: _nip.text.trim(),
            jenis: jenis,
            latitude: pos.latitude,
            longitude: pos.longitude,
          ))
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw Exception(
              'Koneksi lambat. Data akan terkirim saat online, jangan ulangi.',
            ),
          );
      _pesan('Absen $jenis berhasil');
    } on TimeoutException {
      _pesan('Lokasi terlalu lama didapat. Coba di area terbuka.');
    } catch (e) {
      _pesan(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _pesan(String teks) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(teks)));
  }

  String? _wajib(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sistem Absensi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nama,
                  validator: _wajib,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nip,
                  validator: _wajib,
                  decoration: const InputDecoration(
                    labelText: 'NIP / ID Karyawan',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Koordinat absen'),
              subtitle: Text(_koordinat),
            ),
          ),
          const SizedBox(height: 12),
          if (_loading) const LinearProgressIndicator(),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _loading ? null : () => _absen('Masuk'),
                  icon: const Icon(Icons.login),
                  label: const Text('Absen Masuk'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _loading ? null : () => _absen('Pulang'),
                  icon: const Icon(Icons.logout),
                  label: const Text('Absen Pulang'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Riwayat', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          RiwayatList(stream: _riwayat),
        ],
      ),
    );
  }
}
