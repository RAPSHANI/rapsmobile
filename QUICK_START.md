# ⚡ Quick Start Guide - Dieng Villa Catalog

Panduan cepat untuk menjalankan aplikasi Dieng Villa Catalog dalam 5 langkah.

## 🎯 Prerequisites

✅ Akun Google (untuk Firebase)  
✅ Akun FlutLab (flutlab.io)  
✅ Perangkat Android untuk testing (opsional)

## 🚀 5 Langkah Setup

### 1️⃣ Setup Firebase (10 menit)

```
1. Buka https://console.firebase.google.com/
2. Buat project baru: "dieng-villa-catalog"
3. Aktifkan Firestore Database (test mode)
4. Aktifkan Firebase Storage (test mode)
5. Tambah Android app dengan package: com.example.dieng_villa_catalog
6. Download google-services.json
```

📖 **Detail lengkap**: Lihat [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

---

### 2️⃣ Upload ke FlutLab (5 menit)

```
1. Login ke https://flutlab.io/
2. Import project ini (upload atau dari Git)
3. Tunggu FlutLab load project
```

---

### 3️⃣ Upload google-services.json (2 menit)

```
1. Di FlutLab, buka folder: android/app/
2. HAPUS file google-services.json (template) jika ada
3. Upload file google-services.json dari Firebase
4. Pastikan lokasi: android/app/google-services.json
```

⚠️ **PENTING**: File harus asli dari Firebase, bukan template!

---

### 4️⃣ Build APK (10 menit)

```
1. Di FlutLab, klik menu "Build"
2. Pilih "Build APK"
3. Tunggu proses build selesai (5-10 menit)
4. Download APK
```

---

### 5️⃣ Install & Test (5 menit)

```
1. Transfer APK ke perangkat Android
2. Install APK (enable "Install from unknown sources" jika perlu)
3. Buka aplikasi
4. Test upload villa di tab "Partner"
5. Lihat villa yang di-upload di tab "Villa"
```

---

## ✅ Verification Checklist

Setelah setup, verifikasi:

- [ ] APK berhasil di-build tanpa error
- [ ] Aplikasi bisa dibuka di Android
- [ ] Tab "Villa" menampilkan "Belum ada villa"
- [ ] Tab "Partner" menampilkan form upload
- [ ] Upload villa berhasil (data masuk ke Firestore)
- [ ] Villa yang di-upload muncul di tab "Villa"
- [ ] Klik villa menampilkan detail dengan foto

---

## 🐛 Troubleshooting Cepat

### ❌ Build Gagal
**Fix**: Pastikan `google-services.json` di lokasi yang benar: `android/app/google-services.json`

### ❌ Upload Gagal
**Fix**: 
1. Cek Firestore & Storage sudah aktif di Firebase Console
2. Cek rules dalam test mode (allow read, write)
3. Cek koneksi internet perangkat

### ❌ Data Tidak Muncul
**Fix**: Pull to refresh (swipe down) di tab Villa

---

## 📚 Dokumentasi Lengkap

- **Setup Firebase**: [FIREBASE_SETUP.md](FIREBASE_SETUP.md)
- **Panduan Lengkap**: [README.md](README.md)
- **Changelog**: [CHANGELOG.md](CHANGELOG.md)
- **Contributing**: [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 🎉 Selesai!

Jika semua langkah berhasil, aplikasi Anda sudah siap digunakan!

**Next Steps:**
1. Tambah lebih banyak villa melalui tab Partner
2. Customize UI sesuai kebutuhan
3. Implement fitur tambahan (auth, rating, dll)

---

**Happy Coding! 🚀**
