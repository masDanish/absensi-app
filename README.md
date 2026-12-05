# Aplikasi Absensi (Flutter + Firebase)

Folder `android/` dan `lib/firebase_options.dart` belum ada di zip.
Keduanya dibuat di komputer Anda lewat langkah di bawah.

## Kebutuhan
Flutter 3.29 atau lebih baru, Android Studio, Node.js, akun Google.
Cek dengan `flutter doctor`.

## Langkah
1. Ekstrak zip, lalu buka folder `absensi_app` di VS Code. Buka Terminal.
2. Buat file Android:

       flutter create . --platforms=android --org com.namaanda --project-name absensi_app

3. Salin `setup/AndroidManifest.xml` ke `android/app/src/main/AndroidManifest.xml` (timpa).
4. Pasang package:

       flutter pub add firebase_core cloud_firestore geolocator
       flutter pub add dev:flutter_lints

5. Di console.firebase.google.com: buat proyek, buat Firestore Database
   (lokasi asia-southeast2), lalu di tab Rules tempel isi `setup/firestore.rules`
   dan klik Publish.
6. Hubungkan aplikasi ke Firebase:

       npm install -g firebase-tools
       firebase login
       dart pub global activate flutterfire_cli
       flutterfire configure

7. Sambungkan HP (USB debugging aktif), lalu:

       flutter analyze
       flutter test
       flutter run

8. Buat APK:

       flutter build apk --release

   Hasil: `build/app/outputs/flutter-apk/app-release.apk`

## Kendala
- `firebase_options.dart` tidak ditemukan: ulangi langkah 6.
- `flutterfire` tidak dikenali: tambahkan folder Pub cache `bin` ke PATH.
- `permission-denied`: publish ulang Rules (langkah 5).
- Error `minSdkVersion`: naikkan `minSdk` di `android/app/build.gradle.kts`.

Rules di atas hanya untuk demo (tanpa login).
