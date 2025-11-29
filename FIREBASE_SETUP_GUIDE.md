# Panduan Setup Firebase untuk Villa Dieng Catalog

## Langkah-langkah Detail Setup Firebase

### 1. Membuat Project Firebase

1. Buka browser dan kunjungi [Firebase Console](https://console.firebase.google.com/)
2. Login dengan akun Google Anda
3. Klik tombol **"Add project"** atau **"Tambah project"**
4. Masukkan nama project: **"villa-dieng-catalog"** (atau nama lain yang Anda inginkan)
5. Klik **"Continue"**
6. (Opsional) Disable Google Analytics jika tidak diperlukan
7. Klik **"Create project"**
8. Tunggu hingga project selesai dibuat
9. Klik **"Continue"** untuk masuk ke dashboard project

### 2. Menambahkan Android App ke Firebase

1. Di dashboard Firebase, klik ikon **Android** (robot hijau)
2. Isi form registrasi app:
   - **Android package name**: `com.villacatalog.dieng` (HARUS SAMA PERSIS)
   - **App nickname**: Villa Dieng Catalog (opsional)
   - **Debug signing certificate SHA-1**: (kosongkan untuk development)
3. Klik **"Register app"**
4. Klik **"Download google-services.json"**
5. **PENTING**: Simpan file `google-services.json` yang di-download
6. Klik **"Next"** sampai selesai

### 3. Memasang File google-services.json

1. Buka folder project Anda
2. Navigate ke folder: `android/app/`
3. **Replace** file `google-services.json` yang sudah ada dengan file yang baru di-download
4. Pastikan lokasi file: `android/app/google-services.json`

### 4. Mengaktifkan Cloud Firestore

1. Di Firebase Console, klik menu **"Firestore Database"** di sidebar kiri
2. Klik tombol **"Create database"**
3. Pilih mode:
   - **Production mode** (lebih aman, tapi perlu setup rules)
   - **Test mode** (untuk development, lebih mudah) ✅ Pilih ini untuk mulai
4. Pilih lokasi database server:
   - Untuk Indonesia, pilih: **asia-southeast1 (Singapore)** atau **asia-southeast2 (Jakarta)**
5. Klik **"Enable"**
6. Tunggu hingga database dibuat

### 5. Setup Firestore Security Rules

Setelah Firestore dibuat, setup security rules:

1. Di halaman Firestore Database, klik tab **"Rules"**
2. Untuk **Development/Testing**, paste rules berikut:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

3. Klik **"Publish"**

**⚠️ PENTING**: Rules di atas memperbolehkan semua akses tanpa autentikasi. Cocok untuk development tapi **TIDAK AMAN** untuk production!

### 6. Mengaktifkan Firebase Storage

1. Di Firebase Console, klik menu **"Storage"** di sidebar kiri
2. Klik tombol **"Get started"**
3. Akan muncul dialog tentang security rules
4. Klik **"Next"**
5. Pilih lokasi storage yang sama dengan Firestore (contoh: asia-southeast1)
6. Klik **"Done"**
7. Tunggu hingga Storage diaktifkan

### 7. Setup Storage Security Rules

1. Di halaman Storage, klik tab **"Rules"**
2. Untuk **Development/Testing**, paste rules berikut:

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if true;
    }
  }
}
```

3. Klik **"Publish"**

**⚠️ PENTING**: Rules di atas memperbolehkan semua akses tanpa autentikasi. Cocok untuk development tapi **TIDAK AMAN** untuk production!

### 8. Verifikasi Setup

Checklist untuk memastikan setup sudah benar:

- [ ] File `google-services.json` sudah di-replace di folder `android/app/`
- [ ] Cloud Firestore sudah aktif
- [ ] Firestore Security Rules sudah di-publish
- [ ] Firebase Storage sudah aktif
- [ ] Storage Security Rules sudah di-publish
- [ ] Package name di `google-services.json` adalah `com.villacatalog.dieng`

## Setup di FlutLab

### Upload Project ke FlutLab

1. Buka [FlutLab.io](https://flutlab.io/)
2. Login atau Register
3. Klik **"New Project"**
4. Pilih salah satu:
   - **Import from GitHub**: Jika project sudah di GitHub
   - **Upload ZIP**: Zip folder project dan upload
   - **Import from Drive**: Jika project di Google Drive

### Konfigurasi di FlutLab

1. Setelah project ter-import, FlutLab akan otomatis mendeteksi `pubspec.yaml`
2. Klik **"Pub Get"** untuk install dependencies
3. Tunggu hingga selesai
4. File `google-services.json` sudah otomatis terbaca

### Running di FlutLab

1. Klik tombol **"Run"** (play button)
2. Pilih device/emulator
3. Tunggu proses build (pertama kali bisa lama, 5-10 menit)
4. App akan running di emulator

### Build APK di FlutLab

1. Klik menu **"Build"** di toolbar
2. Pilih **"Build APK"**
3. Tunggu proses build (bisa 10-15 menit)
4. Setelah selesai, klik **"Download APK"**
5. Install APK di Android device untuk testing

## Testing Aplikasi

### Test Upload Villa

1. Jalankan aplikasi
2. Buka tab **"Partner"**
3. Isi form:
   - Nama: "Villa Test Dieng"
   - Harga: 500000
   - Deskripsi: "Villa dengan pemandangan gunung"
4. Upload foto (pilih 1-3 foto)
5. Klik **"TAMBAH VILLA"**
6. Tunggu upload selesai
7. Buka tab **"Villa"** untuk melihat villa yang baru ditambahkan

### Verifikasi di Firebase Console

1. Buka Firebase Console
2. Buka **"Firestore Database"**
3. Anda akan melihat collection `villas` dengan dokumen baru
4. Buka **"Storage"**
5. Anda akan melihat folder `villas/photos` dengan foto yang di-upload

## Troubleshooting

### Error: "google-services.json not found"
**Solusi**: Pastikan file ada di `android/app/google-services.json`

### Error: "FirebaseException: Permission denied"
**Solusi**: Check Firestore dan Storage rules sudah di-set dengan benar

### Error: "Failed to upload file"
**Solusi**: 
- Check koneksi internet
- Check Storage rules
- Check quota Storage (free tier: 5GB)

### APK Build Failed di FlutLab
**Solusi**:
- Check error message di console
- Pastikan `google-services.json` valid
- Pastikan package name konsisten
- Coba rebuild lagi (kadang server sibuk)

### Upload foto sangat lambat
**Solusi**:
- Compress foto sebelum upload
- Check koneksi internet
- Gunakan foto dengan ukuran < 2MB

## Production Setup (Untuk Aplikasi Live)

Jika aplikasi sudah siap untuk production, lakukan hal berikut:

### 1. Update Firestore Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /villas/{villaId} {
      // Semua user bisa read
      allow read: if true;
      
      // Hanya authenticated user yang bisa write
      allow write: if request.auth != null;
    }
  }
}
```

### 2. Update Storage Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /villas/{allPaths=**} {
      // Semua user bisa read
      allow read: if true;
      
      // Hanya authenticated user yang bisa upload
      allow write: if request.auth != null;
    }
  }
}
```

### 3. Implementasi Firebase Authentication

Tambahkan authentication untuk Partner:
- Email/Password authentication
- Google Sign-In
- Phone authentication

### 4. Monitoring & Analytics

1. Aktifkan Google Analytics
2. Setup Crashlytics untuk error monitoring
3. Monitor usage di Firebase Console

## Support & Resources

- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [FlutLab Documentation](https://flutlab.io/docs)

---

**Catatan**: Panduan ini dibuat untuk development/learning. Untuk production app, implementasikan security best practices dan authentication yang proper.
