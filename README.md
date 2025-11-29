# Dieng Villa Catalog - Aplikasi Mobile Flutter

Aplikasi mobile berbasis Flutter untuk katalog villa di Dieng, dengan integrasi Firebase Cloud Firestore dan Firebase Storage.

## 📱 Fitur Utama

### 1. Halaman Villa
- Menampilkan daftar villa dari Firebase Cloud Firestore
- Foto villa, harga per malam, dan deskripsi singkat
- Filter dan pencarian villa (dapat dikembangkan)
- Refresh untuk memuat data terbaru

### 2. Halaman Detail Villa
- Informasi lengkap villa: nama, harga, lokasi, kapasitas
- Galeri foto dengan thumbnail navigasi
- Audio deskripsi villa (dapat diputar langsung)
- Video dari Firebase Storage dengan player Chewie
- Video YouTube dengan player terintegrasi
- Daftar fasilitas villa
- Informasi kontak pemilik villa
- Tombol untuk menghubungi pemilik

### 3. Halaman Partner
- Form upload untuk owner villa
- Upload multiple foto villa
- Upload video dan audio ke Firebase Storage
- Input data villa: nama, harga, deskripsi, lokasi, kapasitas
- Tambah fasilitas villa secara dinamis
- Link YouTube (opsional)
- Informasi pemilik: nama dan nomor telepon
- Validasi form lengkap

## 🔧 Teknologi & Dependencies

### Firebase (Versi Lama - Kompatibel dengan FlutLab)
- `firebase_core: ^1.24.0` - Core Firebase
- `cloud_firestore: ^3.5.1` - Database Firestore
- `firebase_storage: ^10.3.11` - Storage untuk file

### UI & Media
- `image_picker: ^0.8.6` - Pilih gambar dari galeri/kamera
- `file_picker: ^5.2.5` - Pilih file (video, audio)
- `cached_network_image: ^3.2.3` - Cache gambar dari network
- `video_player: ^2.4.10` - Player untuk video
- `chewie: ^1.4.0` - Video player UI
- `youtube_player_flutter: ^8.1.2` - YouTube player
- `audioplayers: ^3.0.1` - Audio player

### Utilities
- `path: ^1.8.2` - Manipulasi path file
- `intl: ^0.17.0` - Formatting (currency, date)

## 🚀 Cara Setup di FlutLab

### 1. Setup Firebase Project

#### a. Buat Project Firebase
1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Klik "Add project" atau "Tambah project"
3. Masukkan nama project: `dieng-villa-catalog`
4. Ikuti wizard setup hingga selesai

#### b. Aktifkan Firestore Database
1. Di sidebar Firebase Console, pilih **Firestore Database**
2. Klik "Create database"
3. Pilih mode **"Start in test mode"** (untuk development)
4. Pilih lokasi server (pilih yang terdekat, misalnya `asia-southeast1`)
5. Klik "Enable"

#### c. Aktifkan Firebase Storage
1. Di sidebar Firebase Console, pilih **Storage**
2. Klik "Get started"
3. Gunakan rules default untuk test mode:
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.time < timestamp.date(2025, 12, 31);
    }
  }
}
```
4. Klik "Next" dan pilih lokasi storage yang sama dengan Firestore
5. Klik "Done"

#### d. Setup Android App di Firebase
1. Di Project Overview, klik icon Android
2. Masukkan package name: `com.example.dieng_villa_catalog`
3. App nickname (opsional): `Dieng Villa Catalog`
4. **Download file `google-services.json`**
5. Klik "Next" hingga selesai

### 2. Konfigurasi di FlutLab

#### a. Upload Project ke FlutLab
1. Login ke [FlutLab](https://flutlab.io/)
2. Buat project baru atau import dari Git
3. Upload semua file dari repository ini

#### b. Replace google-services.json
1. Di FlutLab, buka folder `android/app/`
2. **Hapus** file `google-services.json` yang ada (template)
3. **Upload** file `google-services.json` yang didownload dari Firebase Console
4. Pastikan file berada di path: `android/app/google-services.json`

#### c. Verifikasi Package Name
Pastikan package name di beberapa file sesuai:

**File: `android/app/build.gradle`**
```gradle
defaultConfig {
    applicationId "com.example.dieng_villa_catalog"
    ...
}
```

**File: `android/app/src/main/AndroidManifest.xml`**
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.example.dieng_villa_catalog">
```

### 3. Build APK di FlutLab

1. Di FlutLab, klik menu **"Build"**
2. Pilih **"Build APK"**
3. Tunggu proses build selesai (5-10 menit)
4. Download APK yang sudah jadi
5. Install APK di perangkat Android untuk testing

## 📂 Struktur Project

```
dieng_villa_catalog/
├── android/                      # Konfigurasi Android
│   ├── app/
│   │   ├── build.gradle         # Build config dengan Firebase
│   │   ├── google-services.json # File dari Firebase Console (WAJIB DIGANTI)
│   │   └── src/
│   │       └── main/
│   │           ├── AndroidManifest.xml
│   │           └── kotlin/
│   │               └── com/example/dieng_villa_catalog/
│   │                   └── MainActivity.kt
│   └── build.gradle             # Project-level gradle
│
├── lib/                         # Source code Dart/Flutter
│   ├── main.dart               # Entry point aplikasi
│   ├── models/
│   │   └── villa.dart          # Model data Villa
│   ├── screens/
│   │   ├── home_screen.dart    # Screen utama dengan bottom nav
│   │   ├── villa_list_screen.dart      # Daftar villa
│   │   ├── villa_detail_screen.dart    # Detail villa
│   │   └── partner_screen.dart         # Form upload villa
│   └── services/
│       └── firebase_service.dart       # Service Firebase operations
│
├── assets/                     # Assets (buat folder ini jika perlu)
│   ├── images/
│   └── icons/
│
├── pubspec.yaml               # Dependencies Flutter
└── README.md                  # File ini
```

## 🔥 Struktur Data Firestore

### Collection: `villas`

Setiap dokumen villa memiliki struktur:

```json
{
  "name": "Villa Dieng Indah",
  "description": "Villa nyaman dengan pemandangan pegunungan Dieng...",
  "price": 500000,
  "photoUrls": [
    "https://firebasestorage.googleapis.com/.../photo1.jpg",
    "https://firebasestorage.googleapis.com/.../photo2.jpg"
  ],
  "videoUrl": "https://firebasestorage.googleapis.com/.../video.mp4",
  "audioUrl": "https://firebasestorage.googleapis.com/.../audio.mp3",
  "youtubeUrl": "https://youtube.com/watch?v=xxxxx",
  "location": "Dieng Kulon, Banjarnegara",
  "capacity": 6,
  "facilities": [
    "WiFi",
    "Dapur",
    "TV",
    "Air Panas"
  ],
  "createdAt": "Timestamp",
  "ownerName": "Budi Santoso",
  "ownerPhone": "081234567890"
}
```

## 📝 Cara Menggunakan Aplikasi

### Untuk User (Melihat Villa)
1. Buka aplikasi
2. Tab **"Villa"** menampilkan daftar villa
3. Tap pada card villa untuk melihat detail
4. Di halaman detail, Anda bisa:
   - Swipe foto villa
   - Putar audio deskripsi
   - Tonton video villa
   - Tonton video YouTube
   - Lihat fasilitas
   - Hubungi pemilik villa

### Untuk Partner/Owner (Upload Villa)
1. Buka aplikasi
2. Pilih tab **"Partner"**
3. Isi form dengan lengkap:
   - Nama villa (wajib)
   - Deskripsi (wajib)
   - Harga per malam (wajib)
   - Lokasi (wajib)
   - Kapasitas (wajib)
   - Fasilitas (tambah satu per satu)
   - Upload minimal 1 foto (wajib)
   - Upload video (opsional)
   - Upload audio deskripsi (opsional)
   - Link YouTube (opsional)
   - Nama dan telepon pemilik (wajib)
4. Klik tombol **"Tambahkan Villa"**
5. Tunggu proses upload selesai
6. Villa akan muncul di halaman Villa

## ⚠️ Catatan Penting

### Untuk FlutLab Environment
- ✅ Menggunakan Firebase versi lama (tanpa BOM atau FlutterFire CLI)
- ✅ Kompatibel dengan build system FlutLab
- ✅ Struktur sederhana tanpa kompleksitas berlebih
- ❌ JANGAN gunakan `flutterfire configure`
- ❌ JANGAN gunakan Firebase BOM di gradle
- ❌ JANGAN update versi Firebase tanpa testing

### File yang WAJIB Diganti
1. **`android/app/google-services.json`** - Download dari Firebase Console Anda
2. Jangan gunakan file template yang ada di repository

### Permissions Android
Aplikasi memerlukan permissions:
- Internet (untuk akses Firebase)
- Read/Write External Storage (untuk upload file)
- Camera (untuk foto dari kamera)

Semua sudah dikonfigurasi di `AndroidManifest.xml`

## 🐛 Troubleshooting

### Error: "Default FirebaseApp is not initialized"
**Solusi**: Pastikan `google-services.json` sudah benar dan di lokasi yang tepat (`android/app/google-services.json`)

### Error: Build Gagal di FlutLab
**Solusi**: 
1. Pastikan semua dependencies di `pubspec.yaml` menggunakan versi yang tertera
2. Jangan update versi tanpa testing
3. Clean build dan rebuild: Build → Clean → Build APK

### Error: Upload File Gagal
**Solusi**:
1. Pastikan Firebase Storage sudah diaktifkan
2. Cek Storage Rules di Firebase Console
3. Pastikan koneksi internet stabil

### Villa Tidak Muncul di List
**Solusi**:
1. Cek Firestore Database sudah ada collection `villas`
2. Cek Firestore Rules mengizinkan read
3. Pull to refresh di halaman Villa

### Video/Audio Tidak Bisa Diputar
**Solusi**:
1. Pastikan URL valid dari Firebase Storage
2. Cek format file (MP4 untuk video, MP3 untuk audio)
3. Pastikan koneksi internet stabil

## 🔐 Security Rules (Production)

Untuk production, ubah Firestore dan Storage rules:

### Firestore Rules (Production)
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /villas/{villaId} {
      // Semua orang bisa read
      allow read: if true;
      // Hanya authenticated user yang bisa write
      allow write: if request.auth != null;
    }
  }
}
```

### Storage Rules (Production)
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /villas/{allPaths=**} {
      // Semua orang bisa read
      allow read: if true;
      // Hanya authenticated user yang bisa write
      allow write: if request.auth != null;
    }
  }
}
```

## 📈 Pengembangan Lebih Lanjut

Fitur yang bisa ditambahkan:
- [ ] Authentication untuk partner (Firebase Auth)
- [ ] Edit dan hapus villa oleh owner
- [ ] Rating dan review villa
- [ ] Booking system
- [ ] Push notifications
- [ ] Search dan filter advanced
- [ ] Maps integration untuk lokasi villa
- [ ] Payment integration
- [ ] Admin dashboard

## 👨‍💻 Developer

Project ini dibuat untuk kebutuhan pembelajaran kampus dengan fokus pada:
- Integrasi Firebase di Flutter
- Upload file ke Firebase Storage
- CRUD operations dengan Firestore
- Media playback (audio, video, YouTube)
- Form handling dan validation
- Kompatibilitas dengan FlutLab environment

## 📄 License

Project ini dibuat untuk tujuan edukasi.

---

**Selamat mencoba! Jika ada pertanyaan atau error, silakan periksa troubleshooting guide di atas.**
