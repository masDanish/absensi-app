import 'package:cloud_firestore/cloud_firestore.dart';

class Absensi {
  final String nama;
  final String nip;
  final String jenis; // 'Masuk' atau 'Pulang'
  final double latitude;
  final double longitude;
  final DateTime? waktu;

  const Absensi({
    required this.nama,
    required this.nip,
    required this.jenis,
    required this.latitude,
    required this.longitude,
    this.waktu,
  });

  Map<String, dynamic> toMap() => {
        'nama': nama,
        'nip': nip,
        'jenis': jenis,
        'latitude': latitude,
        'longitude': longitude,
        'waktu': FieldValue.serverTimestamp(), // jam server, bukan jam HP
      };

  factory Absensi.fromMap(Map<String, dynamic> data) => Absensi(
        nama: data['nama'] as String? ?? '-',
        nip: data['nip'] as String? ?? '-',
        jenis: data['jenis'] as String? ?? '-',
        latitude: (data['latitude'] as num?)?.toDouble() ?? 0,
        longitude: (data['longitude'] as num?)?.toDouble() ?? 0,
        waktu: (data['waktu'] as Timestamp?)?.toDate(),
      );
}
