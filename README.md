# Katalog Villa Dieng (FlutLab Ready)

Aplikasi Flutter sederhana berbasis modul kampus untuk katalog villa di kawasan Dieng. Proyek ini memprioritaskan kompatibilitas dengan FlutLab sehingga **tidak** memakai Firebase BOM maupun FlutterFire CLI. Data utama tersimpan di Firebase Cloud Firestore dan berkas media (foto, video, audio) berada di Firebase Storage.

## Fitur Utama
- **Halaman Villa**: daftar seluruh villa dengan foto sampul, harga per malam, dan deskripsi singkat yang dibaca langsung dari koleksi `villas` di Firestore.
- **Halaman Detail**: menampilkan galeri foto, deskripsi lengkap, fasilitas, highlight, audio narasi (just_audio), video promosi dari Firebase Storage (video_player), dan embed video YouTube (youtube_player_flutter).
- **Halaman Partner**: form untuk pemilik villa mengunggah foto utama, hingga 5 foto galeri, audio MP3/WAV, video MP4, nama, harga, deskripsi, lokasi, serta link YouTube. File akan diunggah ke Storage dan metadata dicatat ke Firestore.

## Struktur Folder
```
lib/
├── firebase_options.dart      # Isi manual opsi Firebase per platform
├── main.dart                  # Entry-point + MultiProvider
├── models/villa.dart          # Entity & mapper Firestore
├── pages/
│   ├── home_page.dart         # Bottom navigation (Villa / Partner)
│   ├── partner_page.dart      # Form unggah data villa
│   ├── villa_detail_page.dart # Detail + audio/video/YouTube
│   └── villa_list_page.dart   # Stream daftar villa
├── services/
│   ├── partner_service.dart   # Upload file & simpan metadata
│   └── villa_repository.dart  # Stream/List detail villa
└── widgets/villa_card.dart    # Kartu daftar villa
```

## Versi & Dependensi Firebase
| Paket              | Versi        | Alasan                                             |
|-------------------|--------------|----------------------------------------------------|
| `firebase_core`   | `^1.24.0`    | Versi stabil lama yang kompatibel dengan Flutter 3.3/FlutLab |
| `cloud_firestore` | `^3.5.0`     | Mendukung struktur dokumen sederhana, tanpa BOM    |
| `firebase_storage`| `^10.3.9`    | API upload standar sesuai modul kampus             |

Tambahan paket penting: `just_audio`, `video_player`, `youtube_player_flutter`, `file_picker`, `image_picker`, `cached_network_image`, `provider`, `intl`.

## Konfigurasi Firebase (Tanpa FlutterFire CLI)
1. **Buat project Firebase** dan aktifkan Firestore + Storage.
2. **Unduh file konfigurasi manual**:
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
   - Jika diperlukan, file web config (`firebase-config.js`) untuk FlutLab web runner.
3. **Isi `lib/firebase_options.dart`** dengan kredensial yang sama dari Firebase console (Project settings → General). Semua konstanta bertuliskan `YOUR_...` harus diganti.
4. **Atur aturan Firestore & Storage** sesuai kebutuhan. Contoh sederhana selama pengembangan:
   ```
   // Firestore (Test only)
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /{document=**} {
         allow read, write: if request.time < timestamp.date(2025, 1, 1);
       }
     }
   }
   ```
5. **Struktur dokumen koleksi `villas`**:
   ```json
   {
     "name": "Villa Kabut Dieng",
     "pricePerNight": 650000,
     "description": "Villa dengan view sunrise...",
     "thumbnailUrl": "https://storage.googleapis.com/...",
     "galleryUrls": [
       "https://storage.googleapis.com/.../1.jpg",
       "https://storage.googleapis.com/.../2.jpg"
     ],
     "audioUrl": "https://storage.googleapis.com/.../audio.mp3",
     "videoUrl": "https://storage.googleapis.com/.../video.mp4",
     "youtubeVideoId": "dQw4w9WgXcQ",
     "location": "Jl. Telaga Warna, Dieng",
     "facilities": ["Wifi", "Sarapan", "Air panas"],
     "highlights": ["Sunrise view", "Api unggun"],
     "createdAt": {"_seconds": 0, "_nanoseconds": 0}
   }
   ```

## Cara Menggunakan di FlutLab
1. **Download ZIP** repositori ini lalu *Upload Project* di FlutLab.
2. Buka `pubspec.yaml`, klik **Packages get**.
3. Buka `lib/firebase_options.dart` dan isi kredensial Firebase manual.
4. Tambahkan `google-services.json` melalui panel *Files* (drag & drop ke `android/app`).
5. Tekan **Run** → pilih device Android. Pastikan log menunjukkan `Initialized Firebase` tanpa error.

> **Catatan:** FlutLab menjalankan Flutter 3.3 (stable). Versi dependensi di `pubspec.yaml` sudah disesuaikan sehingga tidak memerlukan Firebase BOM.

## Menjalankan Secara Lokal
```bash
flutter pub get
flutter analyze
flutter run
```
Jika Flutter SDK Anda lebih baru (3.10+), gunakan channel `stable` dan pastikan versi plugin masih kompatibel atau kunci versi Flutter ke 3.7/3.10 sebelum build APK.

## Testing & QA
- `flutter analyze` memastikan tidak ada masalah lint.
- `flutter test` (belum ada test bawaan; silakan tambahkan sesuai modul).
- Uji manual:
  - Tambah data lewat halaman Partner dan cek Firestore & Storage apakah field sesuai.
  - Pastikan audio/video Storage dan video YouTube dapat diputar di halaman detail.
  - Simulasikan jaringan lambat (mis. Network Link Conditioner) untuk memeriksa indikator loading.

## Tips Operasional
- **Upload media** dibatasi 5 foto tambahan untuk menjaga kuota Storage gratis.
- **Validasi**: Harga wajib angka dan deskripsi minimal 20 karakter, meminimalkan entry kosong.
- **YouTube ID** otomatis diekstrak dari URL (format `youtu.be` maupun `watch?v=`).
- **Offline cache**: Firestore diaktifkan `persistenceEnabled` sehingga data terakhir masih tampil saat offline.

## Roadmap Lanjutan
- Tambahkan autentikasi owner dengan `firebase_auth` + Role-based Firestore rules.
- Mode admin untuk moderasi konten sebelum tampil di katalog publik.
- Integrasi Google Maps / rute menuju villa.

Selamat menggunakan! Jika memerlukan sample data tambahan atau bantuan build APK, cukup jalankan `flutter build apk --release` setelah menyalin file konfigurasi Firebase ke folder platform terkait.
