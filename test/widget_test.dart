import 'package:absensi_app/models/absensi.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fromMap membaca koordinat', () {
    final a = Absensi.fromMap({'latitude': -7, 'longitude': 110.4});
    expect(a.latitude, -7.0);
    expect(a.longitude, 110.4);
  });
}
