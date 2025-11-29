# 🏔️ Dieng Villa Catalog

Aplikasi mobile Flutter untuk katalog villa di kawasan wisata Dieng. Aplikasi ini dibangun menggunakan Firebase Cloud Firestore dan Firebase Storage, dengan arsitektur yang sederhana dan kompatibel dengan **FlutLab**.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

## 📱 Fitur Utama

### 1. Halaman Villa (Villa List)
- Menampilkan daftar villa dari Firebase Cloud Firestore
- Foto villa dengan Cached Network Image
- Harga dalam format Rupiah
- Deskripsi singkat villa
- Rating dan kapasitas
- Fitur pencarian villa
- Filter berdasarkan harga dan kapasitas

### 2. Halaman Detail Villa
- Gallery foto villa (swipe untuk melihat semua foto)
- **Audio Deskripsi** - Pemutaran audio dari Firebase Storage
- **Video Villa** - Pemutaran video dari Firebase Storage
- **Video YouTube** - Embedded YouTube player
- Informasi lengkap villa (fasilitas, harga, kapasitas)
- Kontak owner (telepon & WhatsApp)
- Tombol pesan sekarang

### 3. Halaman Partner (Upload Villa)
- Form pendaftaran villa baru untuk owner
- Upload multiple foto (max 10 foto)
- Upload file audio (MP3, WAV, M4A - max 10MB)
- Upload file video (MP4, MOV - max 50MB)
- Input link YouTube
- Pilih fasilitas (WiFi, AC, TV, Dapur, dll)
- Progress upload real-time
- Validasi form

## 🛠️ Tech Stack

| Teknologi | Versi | Keterangan |
|-----------|-------|------------|
| Flutter | >=2.17.0 | Framework UI |
| firebase_core | ^1.24.0 | Firebase Core (versi lama) |
| cloud_firestore | ^3.5.1 | Database |
| firebase_storage | ^10.3.11 | File Storage |
| audioplayers | ^1.1.1 | Audio Player |
| video_player | ^2.4.10 | Video Player |
| youtube_player_flutter | ^8.1.2 | YouTube Player |
| cached_network_image | ^3.2.3 | Image Caching |
| image_picker | ^0.8.6+1 | Image Picker |
| file_picker | ^5.2.5 | File Picker |

> ⚠️ **PENTING**: Project ini menggunakan versi Firebase lama yang **TANPA Firebase BOM** dan **TANPA FlutterFire CLI**, sehingga kompatibel dengan FlutLab dan proses build APK berjalan lancar.

## 📁 Struktur Project

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/
│   └── villa_model.dart      # Model data Villa
├── screens/
│   ├── villa_list_screen.dart    # Halaman daftar villa
│   ├── villa_detail_screen.dart  # Halaman detail villa
│   └── partner_screen.dart       # Halaman upload villa
├── services/
│   └── firebase_service.dart     # Firebase operations
├── widgets/
│   ├── loading_widget.dart       # Loading components
│   └── error_widget.dart         # Error components
└── utils/
    ├── constants.dart            # App constants
    └── helpers.dart              # Helper functions
```

## 🔥 Firebase Setup

### 1. Buat Project Firebase
1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Klik "Add project" dan ikuti wizard
3. Aktifkan Google Analytics (opsional)

### 2. Setup Android App
1. Di Firebase Console, klik "Add app" → Android
2. Masukkan package name: `com.dieng.villacatalog`
3. Download `google-services.json`
4. Letakkan file di `android/app/google-services.json`

### 3. Setup Cloud Firestore
1. Di Firebase Console, buka Firestore Database
2. Klik "Create database"
3. Pilih mode "Start in test mode"
4. Pilih lokasi server terdekat

**Struktur Collection:**
```
villas/
  ├── {villa_id}/
  │   ├── nama: string
  │   ├── deskripsi: string
  │   ├── harga: number
  │   ├── alamat: string
  │   ├── kapasitas: number
  │   ├── rating: number
  │   ├── fasilitas: array
  │   ├── fotoUrls: array
  │   ├── audioUrl: string (nullable)
  │   ├── videoUrl: string (nullable)
  │   ├── youtubeUrl: string (nullable)
  │   ├── ownerName: string
  │   ├── ownerPhone: string
  │   └── createdAt: timestamp
```

### 4. Setup Firebase Storage
1. Di Firebase Console, buka Storage
2. Klik "Get started"
3. Pilih mode "Start in test mode"

**Struktur Folder Storage:**
```
villas/
  ├── {villa_id}/
  │   ├── photos/
  │   │   ├── {timestamp}.jpg
  │   │   └── ...
  │   ├── audio/
  │   │   └── {timestamp}.mp3
  │   └── videos/
  │       └── {timestamp}.mp4
```

### 5. Security Rules (Production)

**Firestore Rules:**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /villas/{villaId} {
      allow read: if true;
      allow create: if true;
      allow update, delete: if false;
    }
  }
}
```

**Storage Rules:**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /villas/{allPaths=**} {
      allow read: if true;
      allow write: if request.resource.size < 50 * 1024 * 1024;
    }
  }
}
```

## 🚀 Cara Menjalankan

### FlutLab (Recommended)
1. Buka [FlutLab.io](https://flutlab.io/)
2. Import project dari GitHub atau upload ZIP
3. Setup `google-services.json` dengan konfigurasi Firebase Anda
4. Klik "Run" atau "Build APK"

### Local Development
```bash
# Clone repository
git clone <repository-url>
cd dieng_villa_catalog

# Install dependencies
flutter pub get

# Run aplikasi
flutter run
```

### Build APK
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

## 📸 Screenshots

| Villa List | Villa Detail | Partner Upload |
|------------|--------------|----------------|
| Daftar villa dengan card | Detail dengan media player | Form upload villa |

## ⚙️ Konfigurasi

### Edit `google-services.json`
Ganti placeholder dengan nilai dari Firebase Console:
```json
{
  "project_info": {
    "project_number": "YOUR_PROJECT_NUMBER",
    "project_id": "YOUR_PROJECT_ID",
    "storage_bucket": "YOUR_PROJECT_ID.appspot.com"
  },
  "client": [
    {
      "client_info": {
        "mobilesdk_app_id": "1:YOUR_APP_ID:android:YOUR_ANDROID_ID",
        "android_client_info": {
          "package_name": "com.dieng.villacatalog"
        }
      },
      "api_key": [
        {
          "current_key": "YOUR_API_KEY"
        }
      ]
    }
  ]
}
```

## 🎨 UI/UX Design

### Color Palette
- Primary: `#1A5F7A` (Teal Blue)
- Secondary: `#159895` (Cyan)
- Accent: `#57C5B6` (Light Teal)
- Background: `#F5F5F5` (Light Gray)

### Typography
- Font Family: Poppins
- Heading: Bold/SemiBold
- Body: Regular/Medium

## 📝 Catatan Penting

1. **Kompatibilitas FlutLab**: 
   - Menggunakan Firebase versi lama (tanpa BOM)
   - Tidak menggunakan FlutterFire CLI
   - Struktur project sederhana

2. **File Size Limits**:
   - Foto: Max 10 foto per villa
   - Audio: Max 10MB
   - Video: Max 50MB

3. **Supported Formats**:
   - Foto: JPG, PNG, WEBP
   - Audio: MP3, WAV, M4A
   - Video: MP4, MOV

## 🤝 Kontribusi

1. Fork repository
2. Buat branch fitur (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## 📄 Lisensi

Project ini dibuat untuk keperluan pembelajaran kampus.

---

**Dibuat dengan ❤️ untuk Dieng Tourism**
