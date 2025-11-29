# 🔥 Panduan Setup Firebase untuk Dieng Villa Catalog

Dokumen ini berisi langkah-langkah detail untuk setup Firebase untuk aplikasi Dieng Villa Catalog.

## 📋 Prasyarat

- Akun Google (untuk Firebase Console)
- Project sudah di-clone atau di-import ke FlutLab
- Koneksi internet stabil

## 🚀 Langkah-langkah Setup

### STEP 1: Buat Project Firebase

1. **Buka Firebase Console**
   - URL: https://console.firebase.google.com/
   - Login dengan akun Google Anda

2. **Buat Project Baru**
   - Klik tombol "Add project" atau "Tambah project"
   - Masukkan nama project: **`dieng-villa-catalog`** (atau nama lain sesuai keinginan)
   - Klik "Continue"

3. **Google Analytics (Opsional)**
   - Untuk development, Anda bisa disable Google Analytics
   - Atau enable jika ingin analytics
   - Klik "Create project"

4. **Tunggu Project Dibuat**
   - Proses pembuatan sekitar 30-60 detik
   - Klik "Continue" setelah selesai

---

### STEP 2: Setup Firestore Database

1. **Buka Firestore Database**
   - Di sidebar kiri Firebase Console, klik **"Firestore Database"**
   - Klik tombol **"Create database"**

2. **Pilih Mode Database**
   - Pilih **"Start in test mode"** untuk development
   - Mode ini mengizinkan read/write tanpa authentication (HANYA untuk development!)
   - Klik "Next"

3. **Pilih Lokasi Server**
   - Pilih lokasi terdekat: **`asia-southeast1 (Singapore)`** atau **`asia-southeast2 (Jakarta)`**
   - **PENTING**: Lokasi tidak bisa diubah setelah dibuat!
   - Klik "Enable"

4. **Tunggu Firestore Aktif**
   - Proses aktivasi sekitar 1-2 menit
   - Anda akan melihat halaman Firestore Database kosong

5. **Verifikasi Rules (Opsional)**
   - Klik tab "Rules"
   - Pastikan rule seperti ini (untuk test mode):
   ```javascript
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /{document=**} {
         allow read, write: if request.time < timestamp.date(2025, 12, 31);
       }
     }
   }
   ```

---

### STEP 3: Setup Firebase Storage

1. **Buka Storage**
   - Di sidebar kiri Firebase Console, klik **"Storage"**
   - Klik tombol **"Get started"**

2. **Setup Security Rules**
   - Gunakan rules default untuk test mode
   - Rules akan seperti ini:
   ```javascript
   rules_version = '2';
   service firebase.storage {
     match /b/{bucket}/o {
       match /{allPaths=**} {
         allow read, write: if request.time < timestamp.date(2025, 12, 31);
       }
     }
   }
   ```
   - Klik "Next"

3. **Pilih Lokasi Storage**
   - **PENTING**: Pilih lokasi yang SAMA dengan Firestore!
   - Contoh: **`asia-southeast1 (Singapore)`**
   - Klik "Done"

4. **Verifikasi Storage Aktif**
   - Anda akan melihat halaman Storage kosong
   - Storage siap digunakan untuk upload file

---

### STEP 4: Setup Android App

1. **Tambah Android App**
   - Di Project Overview (halaman utama), klik icon **Android** 
   - Atau klik ⚙️ (Settings) → Project settings → Scroll ke bawah → Add app → Android

2. **Register App**
   - **Android package name**: `com.example.dieng_villa_catalog`
   - **PENTING**: Package name harus sama persis!
   - App nickname (opsional): `Dieng Villa Catalog`
   - Debug signing certificate SHA-1 (opsional): Kosongkan saja untuk development
   - Klik "Register app"

3. **Download google-services.json**
   - Klik tombol **"Download google-services.json"**
   - **SIMPAN FILE INI dengan baik!**
   - Jangan kehilangan file ini!
   - Klik "Next"

4. **Skip Gradle Configuration**
   - Klik "Next" (konfigurasi sudah ada di project)
   - Klik "Next" lagi
   - Klik "Continue to console"

---

### STEP 5: Upload google-services.json ke FlutLab

1. **Login ke FlutLab**
   - URL: https://flutlab.io/
   - Login dengan akun Anda

2. **Buka Project**
   - Buka project `dieng-villa-catalog`

3. **Navigate ke Folder android/app/**
   - Di file explorer FlutLab, buka folder `android/app/`

4. **Hapus Template File (Jika Ada)**
   - Jika ada file `google-services.json` (template), **HAPUS** file tersebut

5. **Upload File Asli**
   - Klik tombol "Upload" atau drag & drop
   - Upload file `google-services.json` yang didownload dari Firebase Console
   - **Pastikan lokasi file**: `android/app/google-services.json`
   - **Jangan** taruh di folder lain!

6. **Verifikasi File**
   - Buka file `google-services.json`
   - Pastikan berisi data asli dari Firebase (bukan template)
   - Cek ada `project_id`, `api_key`, dll yang valid

---

### STEP 6: Build & Test

1. **Clean Build (Jika Perlu)**
   - Di FlutLab, klik menu "Build"
   - Pilih "Clean"
   - Tunggu selesai

2. **Build APK**
   - Klik menu "Build"
   - Pilih "Build APK"
   - Tunggu proses build (5-10 menit)
   - **Jangan close browser** saat build sedang berjalan

3. **Download APK**
   - Setelah build selesai, download APK
   - Install APK di perangkat Android

4. **Test Aplikasi**
   - Buka aplikasi
   - Test upload villa di tab "Partner"
   - Jika berhasil upload, data akan muncul di tab "Villa"
   - Verifikasi juga di Firebase Console:
     - Firestore: Collection `villas` harus ada dokumen baru
     - Storage: Folder `villas/photos`, `villas/videos`, `villas/audios` harus ada file

---

## ✅ Checklist Setup

Gunakan checklist ini untuk memastikan semua langkah sudah dilakukan:

- [ ] Project Firebase sudah dibuat
- [ ] Firestore Database aktif dan dalam test mode
- [ ] Firebase Storage aktif dan dalam test mode
- [ ] Lokasi Firestore dan Storage sama
- [ ] Android app sudah didaftarkan dengan package name yang benar
- [ ] File `google-services.json` sudah didownload
- [ ] File `google-services.json` sudah diupload ke `android/app/google-services.json` di FlutLab
- [ ] File bukan template, tapi file asli dari Firebase
- [ ] APK berhasil di-build tanpa error
- [ ] Aplikasi bisa upload data ke Firestore dan Storage

---

## 🔍 Verifikasi Setup Berhasil

### Test Upload Villa

1. Buka aplikasi di device
2. Pilih tab **"Partner"**
3. Isi form:
   - Nama: Villa Test
   - Deskripsi: Test upload
   - Harga: 100000
   - Lokasi: Dieng
   - Kapasitas: 4
   - Upload 1 foto
   - Isi nama pemilik dan telepon
4. Klik **"Tambahkan Villa"**

### Cek di Firebase Console

**Firestore:**
1. Buka Firebase Console → Firestore Database
2. Harus ada collection baru: **`villas`**
3. Di dalam collection, ada dokumen dengan data villa yang di-upload
4. Cek field: `name`, `description`, `price`, `photoUrls`, dll

**Storage:**
1. Buka Firebase Console → Storage
2. Harus ada folder: **`villas/photos/`**
3. Di dalam folder, ada file foto yang di-upload
4. Klik file untuk preview

### Test Lihat Villa

1. Di aplikasi, pilih tab **"Villa"**
2. Villa yang tadi di-upload harus muncul di list
3. Klik villa untuk melihat detail
4. Foto harus loading dan tampil
5. Semua data harus sesuai

**Jika semua langkah di atas berhasil, setup Firebase sudah SEMPURNA! 🎉**

---

## 🐛 Troubleshooting

### Error: "Default FirebaseApp is not initialized"

**Penyebab**: File `google-services.json` tidak ada atau salah lokasi

**Solusi**:
1. Pastikan file `google-services.json` ada di `android/app/`
2. Pastikan bukan file template
3. Rebuild APK

---

### Error: Build Gagal dengan "google-services.json missing"

**Penyebab**: File tidak di-recognize oleh build system

**Solusi**:
1. Pastikan path benar: `android/app/google-services.json`
2. Cek file tidak corrupt (buka dan lihat isinya valid JSON)
3. Clean build → Build APK lagi

---

### Error: Upload File Gagal / Stuck

**Penyebab**: Storage rules atau belum aktif

**Solusi**:
1. Cek Firebase Console → Storage, pastikan aktif
2. Cek Storage Rules mengizinkan write
3. Cek koneksi internet perangkat
4. Coba file yang lebih kecil (< 5MB) untuk test

---

### Data Tidak Muncul di List Villa

**Penyebab**: Firestore rules atau data belum tersimpan

**Solusi**:
1. Cek Firebase Console → Firestore, pastikan collection `villas` ada dan ada data
2. Cek Firestore Rules mengizinkan read
3. Pull to refresh di aplikasi (swipe down di list)
4. Cek koneksi internet

---

### Package Name Tidak Cocok

**Error**: "Package name mismatch" atau similar

**Solusi**:
1. Cek package name di `google-services.json` harus: `com.example.dieng_villa_catalog`
2. Cek package name di `android/app/build.gradle` dalam `applicationId`
3. Cek package name di `AndroidManifest.xml` dalam `package`
4. Semua harus sama persis!
5. Jika perlu ganti package name, buat app baru di Firebase Console atau update `google-services.json`

---

## 📞 Bantuan Lebih Lanjut

Jika masih ada masalah:

1. **Cek Firebase Console Status**
   - https://status.firebase.google.com/
   - Pastikan semua service online

2. **Baca Firebase Documentation**
   - Firestore: https://firebase.google.com/docs/firestore
   - Storage: https://firebase.google.com/docs/storage

3. **FlutLab Support**
   - https://flutlab.io/support

---

**Good luck! Setup Firebase seharusnya smooth jika mengikuti panduan ini step by step.** 🚀
