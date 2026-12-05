import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/absensi.dart';

class AbsensiService {
  final _ref = FirebaseFirestore.instance.collection('absensi');

  Future<void> simpan(Absensi absensi) async {
    await _ref.add(absensi.toMap());
  }

  Stream<List<Absensi>> riwayat() {
    return _ref
        .orderBy('waktu', descending: true)
        .limit(50)
        .snapshots()
        .map((s) => s.docs.map((d) => Absensi.fromMap(d.data())).toList());
  }
}
