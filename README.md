# Villa Dieng - Aplikasi Katalog Villa

Aplikasi mobile Flutter untuk katalog villa di Dieng dengan fitur lengkap termasuk upload media, video player, dan integrasi Firebase.

## 📱 Fitur Utama

### 1. Halaman Villa (Home)
- Menampilkan daftar villa dari Firebase Cloud Firestore
- Foto villa dengan image caching
- Informasi harga dan deskripsi singkat
- Fitur pencarian villa
- Real-time updates dari Firestore

### 2. Halaman Detail Villa
- Galeri foto dengan carousel
- Video player dari Firebase Storage
- YouTube video player
- Audio deskripsi dengan player controls
- Tab navigasi (Deskripsi, Media, Fasilitas)
- Informasi pemilik dengan kontak WhatsApp

### 3. Halaman Partner
- Form pendaftaran villa untuk owner
- Upload multiple foto
- Upload video
- Upload audio deskripsi
- Link YouTube
- Pilih fasilitas villa
- Progress indicator saat upload

## 🛠️ Teknologi

- **Flutter** - Framework UI
- **Firebase Core** - Inisialisasi Firebase
- **Cloud Firestore** - Database NoSQL
- **Firebase Storage** - Penyimpanan file media
- **Video Player** - Player video dari URL
- **YouTube Player Flutter** - Player video YouTube
- **Audioplayers** - Player audio
- **Image Picker** - Pilih foto dari galeri/kamera
- **File Picker** - Pilih file video/audio
- **Cached Network Image** - Cache gambar dari network

## 📋 Struktur Project

```
lib/
├── main.dart                 # Entry point & navigasi utama
├── models/
│   └── villa_model.dart      # Model data villa
├── services/
│   ├── firebase_service.dart # Service untuk Firestore
│   └── storage_service.dart  # Service untuk Storage
├── screens/
│   ├── home_screen.dart      # Halaman daftar villa
│   ├── villa_detail_screen.dart # Halaman detail villa
│   └── partner_screen.dart   # Halaman upload villa
└── widgets/
    └── villa_card.dart       # Widget card villa
```

## ⚙️ Setup Firebase

### 1. Buat Project Firebase
1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Buat project baru atau gunakan yang sudah ada
3. Aktifkan **Cloud Firestore** dan **Storage**

### 2. Setup Android
1. Tambahkan aplikasi Android dengan package name `com.example.villa_dieng`
2. Download `google-services.json`
3. Replace file `android/app/google-services.json` dengan file yang didownload

### 3. Konfigurasi Firestore
Buat collection `villas` dengan struktur document:
```json
{
  "nama": "string",
  "deskripsi": "string",
  "harga": "number",
  "alamat": "string",
  "fasilitas": ["array of strings"],
  "fotoUrls": ["array of strings"],
  "videoUrl": "string (optional)",
  "audioUrl": "string (optional)",
  "youtubeUrl": "string (optional)",
  "kapasitas": "number",
  "rating": "number",
  "ownerName": "string",
  "ownerPhone": "string",
  "createdAt": "timestamp",
  "isActive": "boolean"
}
```

### 4. Konfigurasi Storage Rules
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /villas/{villaId}/{allPaths=**} {
      allow read: if true;
      allow write: if true;
    }
  }
}
```

### 5. Konfigurasi Firestore Rules
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /villas/{villaId} {
      allow read: if true;
      allow write: if true;
    }
  }
}
```

## 🚀 Cara Menjalankan

### FlutLab
1. Import project ke FlutLab
2. Setup `google-services.json` dengan konfigurasi Firebase Anda
3. Jalankan aplikasi

### Local Development
```bash
# Clone repository
git clone <repository-url>
cd villa_dieng

# Install dependencies
flutter pub get

# Run aplikasi
flutter run
```

### Build APK
```bash
flutter build apk --release
```

## 📝 Konfigurasi FlutLab

Project ini sudah dikonfigurasi untuk kompatibilitas dengan FlutLab:
- Menggunakan versi Firebase yang stabil dan kompatibel
- Tidak menggunakan Firebase BOM atau FlutterFire CLI
- Struktur project sederhana dan aman
- Dependencies yang teruji di FlutLab

## 🎨 UI/UX

### Tema Warna
- Primary: `#00695C` (Teal 700)
- Primary Dark: `#004D40` (Teal 900)
- Background: `#F5F7FA`
- Card: `#FFFFFF`

### Font
- Font Family: Poppins
- Weights: Regular, Medium, SemiBold, Bold

## 📞 Kontak

Untuk pertanyaan atau bantuan, silakan hubungi developer.

## 📄 Lisensi

Project ini dibuat untuk keperluan pembelajaran dan tugas kampus.

---
**Villa Dieng** - Temukan villa impian Anda di Dieng 🏔️
