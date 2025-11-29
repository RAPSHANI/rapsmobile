# Villa Dieng Catalog

Aplikasi mobile Flutter berbasis FlutLab untuk katalog villa di Dieng dengan integrasi Firebase.

## Fitur Utama

### 1. Halaman Villa (Villa List)
- Menampilkan daftar villa dari Firebase Cloud Firestore
- Menampilkan foto, nama, harga per malam, dan deskripsi singkat
- Indikator untuk foto, video, dan audio yang tersedia
- Navigasi ke detail villa

### 2. Halaman Detail Villa
- Galeri foto dengan page view
- Informasi lengkap villa (nama, harga, deskripsi)
- Audio player untuk deskripsi audio
- Video player untuk video dari Firebase Storage
- YouTube player untuk video YouTube
- Tombol hubungi pemilik

### 3. Halaman Partner (Upload Villa)
- Form untuk menambahkan villa baru
- Upload multiple foto
- Upload video (opsional)
- Upload audio deskripsi (opsional)
- Input URL video YouTube (opsional)
- Input nama, harga, dan deskripsi villa
- Upload otomatis ke Firebase Storage dan Firestore

## Setup Firebase

### Langkah 1: Buat Project Firebase
1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Klik "Add project" atau "Tambah project"
3. Masukkan nama project (contoh: "villa-dieng-catalog")
4. Ikuti langkah-langkah setup

### Langkah 2: Setup Android App
1. Di Firebase Console, klik ikon Android untuk menambahkan Android app
2. Masukkan package name: `com.villacatalog.dieng`
3. Download file `google-services.json`
4. Copy file tersebut ke folder `android/app/google-services.json` (replace file yang ada)

### Langkah 3: Aktifkan Firebase Services
1. **Cloud Firestore:**
   - Di Firebase Console, buka "Firestore Database"
   - Klik "Create database"
   - Pilih "Start in test mode" (untuk development)
   - Pilih lokasi server (pilih yang terdekat)

2. **Firebase Storage:**
   - Di Firebase Console, buka "Storage"
   - Klik "Get started"
   - Pilih "Start in test mode" (untuk development)

3. **Firestore Rules (Test Mode):**
   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /{document=**} {
         allow read, write: if true;
       }
     }
   }
   ```

4. **Storage Rules (Test Mode):**
   ```
   rules_version = '2';
   service firebase.storage {
     match /b/{bucket}/o {
       match /{allPaths=**} {
         allow read, write: if true;
       }
     }
   }
   ```

> **Catatan:** Rules di atas adalah untuk development/testing. Untuk production, gunakan rules yang lebih ketat dengan autentikasi.

### Langkah 4: Struktur Firestore Database
Aplikasi akan membuat collection `villas` dengan dokumen berisi:
```
villas (collection)
  └── {villaId} (document)
      ├── name: string
      ├── description: string
      ├── price: number
      ├── photoUrls: array of strings
      ├── videoUrl: string (optional)
      ├── audioUrl: string (optional)
      ├── youtubeUrl: string (optional)
      └── createdAt: timestamp
```

## Setup di FlutLab

### Langkah 1: Import Project ke FlutLab
1. Buka [FlutLab.io](https://flutlab.io/)
2. Login atau buat akun baru
3. Klik "New Project" → "Import from GitHub" atau upload folder project

### Langkah 2: Konfigurasi Firebase di FlutLab
1. Pastikan file `google-services.json` sudah ada di `android/app/`
2. FlutLab akan otomatis mendeteksi konfigurasi Firebase

### Langkah 3: Build dan Run
1. Klik tombol "Run" di FlutLab
2. Tunggu proses build selesai
3. Aplikasi akan berjalan di emulator

### Langkah 4: Build APK
1. Klik menu "Build" → "Build APK"
2. Tunggu proses build selesai
3. Download APK yang sudah di-generate

## Dependencies (Kompatibel dengan FlutLab)

Aplikasi ini menggunakan versi Firebase lama yang kompatibel dengan FlutLab:

```yaml
dependencies:
  firebase_core: ^1.24.0
  cloud_firestore: ^3.5.1
  firebase_storage: ^10.3.11
  cached_network_image: ^3.2.0
  video_player: ^2.4.7
  audioplayers: ^1.1.1
  youtube_player_flutter: ^8.1.1
  image_picker: ^0.8.6
  file_picker: ^5.2.5
  flutter_spinkit: ^5.1.0
  intl: ^0.17.0
```

## Cara Menggunakan Aplikasi

### Sebagai Pengunjung (User)
1. Buka tab "Villa"
2. Lihat daftar villa yang tersedia
3. Tap pada villa untuk melihat detail
4. Di detail, lihat galeri foto, dengarkan audio, tonton video
5. Klik tombol "Hubungi Pemilik" untuk kontak

### Sebagai Partner (Villa Owner)
1. Buka tab "Partner"
2. Isi form dengan data villa:
   - Nama villa (wajib)
   - Harga per malam (wajib)
   - Deskripsi (wajib)
   - URL YouTube (opsional)
3. Upload file:
   - Foto villa (minimal 1, bisa multiple)
   - Video villa (opsional)
   - Audio deskripsi (opsional)
4. Klik tombol "TAMBAH VILLA"
5. Tunggu proses upload selesai
6. Villa akan muncul di halaman Villa

## Troubleshooting

### Build APK Gagal
- Pastikan file `google-services.json` sudah benar
- Pastikan semua dependencies compatible dengan FlutLab
- Check error di console FlutLab

### Firebase tidak terhubung
- Pastikan package name di `google-services.json` sesuai: `com.villacatalog.dieng`
- Pastikan sudah mengaktifkan Firestore dan Storage di Firebase Console
- Cek Firebase rules sudah di-set dengan benar

### Upload file gagal
- Pastikan Firebase Storage sudah diaktifkan
- Cek Storage rules memperbolehkan write
- Pastikan koneksi internet stabil

## Struktur Project

```
villa_dieng_catalog/
├── android/
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── kotlin/com/villacatalog/dieng/
│   │   │   │   └── MainActivity.kt
│   │   │   └── AndroidManifest.xml
│   │   ├── build.gradle
│   │   └── google-services.json
│   ├── build.gradle
│   └── settings.gradle
├── lib/
│   ├── models/
│   │   └── villa.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── villa_list_screen.dart
│   │   ├── villa_detail_screen.dart
│   │   └── partner_screen.dart
│   ├── services/
│   │   └── firebase_service.dart
│   └── main.dart
├── assets/
│   └── images/
├── pubspec.yaml
└── README.md
```

## Catatan Penting

1. **Versi Firebase**: Aplikasi menggunakan Firebase versi lama (tanpa BOM dan FlutterFire CLI) untuk kompatibilitas dengan FlutLab
2. **Security**: Firebase rules di atas adalah untuk testing. Untuk production, implementasikan authentication dan security rules yang lebih ketat
3. **Storage**: Perhatikan quota Firebase Storage (free tier: 5GB)
4. **File Size**: Batasi ukuran file upload untuk performa optimal
5. **Testing**: Selalu test di real device sebelum publikasi

## Pengembangan Lebih Lanjut

Fitur yang bisa ditambahkan:
- [ ] Authentication untuk Partner
- [ ] Search dan filter villa
- [ ] Booking system
- [ ] Rating dan review
- [ ] Integrasi WhatsApp untuk contact
- [ ] Push notification
- [ ] Favorite villa
- [ ] Map integration
- [ ] Payment gateway

## Support

Untuk pertanyaan atau issue, silakan hubungi developer atau buat issue di repository.

## License

Copyright © 2025 Villa Dieng Catalog
