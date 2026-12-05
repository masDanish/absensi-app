import 'package:flutter/material.dart';

import '../models/absensi.dart';

class RiwayatList extends StatelessWidget {
  final Stream<List<Absensi>> stream;

  const RiwayatList({super.key, required this.stream});

  String _format(DateTime? w) {
    if (w == null) return 'Menyimpan...';
    String dua(int n) => n.toString().padLeft(2, '0');
    return '${dua(w.day)}-${dua(w.month)}-${w.year} '
        '${dua(w.hour)}:${dua(w.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Absensi>>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Gagal memuat: ${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!;
        if (data.isEmpty) return const Text('Belum ada data absen.');

        return Column(
          children: [
            for (final a in data)
              Card(
                child: ListTile(
                  leading: Icon(
                    a.jenis == 'Masuk' ? Icons.login : Icons.logout,
                    color: a.jenis == 'Masuk' ? Colors.green : Colors.orange,
                  ),
                  title: Text('${a.nama} (${a.nip}) - ${a.jenis}'),
                  subtitle: Text(
                    '${_format(a.waktu)}\n'
                    'Lat: ${a.latitude.toStringAsFixed(6)}, '
                    'Long: ${a.longitude.toStringAsFixed(6)}',
                  ),
                  isThreeLine: true,
                ),
              ),
          ],
        );
      },
    );
  }
}
