# Quick Start Guide - Villa Dieng Catalog

## Langkah Cepat untuk Memulai

### 1️⃣ Setup Firebase (15 menit)

1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Buat project baru: "villa-dieng-catalog"
3. Tambahkan Android app dengan package: `com.villacatalog.dieng`
4. Download `google-services.json`
5. Replace file di `android/app/google-services.json`
6. Aktifkan **Cloud Firestore** (pilih asia-southeast1)
7. Aktifkan **Firebase Storage**
8. Set rules ke test mode (allow all) untuk development

**Detail lengkap**: Lihat [FIREBASE_SETUP_GUIDE.md](FIREBASE_SETUP_GUIDE.md)

### 2️⃣ Upload ke FlutLab (5 menit)

1. Buka [FlutLab.io](https://flutlab.io/)
2. Login dengan Google
3. Create New Project → Upload ZIP
4. Zip folder project ini dan upload
5. Tunggu import selesai

**Detail lengkap**: Lihat [FLUTLAB_GUIDE.md](FLUTLAB_GUIDE.md)

### 3️⃣ Install Dependencies (2 menit)

1. Di FlutLab, buka file `pubspec.yaml`
2. Klik tombol **"Pub Get"** di toolbar
3. Tunggu hingga semua packages ter-install

### 4️⃣ Run Aplikasi (10 menit first run)

1. Klik tombol **"Run"** (▶️)
2. Pilih **"FlutLab Android Emulator"**
3. Tunggu build selesai (first run ~10 menit)
4. App akan running di emulator

### 5️⃣ Test Upload Villa (2 menit)

1. Di app, buka tab **"Partner"**
2. Isi form:
   - Nama: Villa Test Dieng
   - Harga: 500000
   - Deskripsi: Villa indah dengan pemandangan gunung
3. Upload 1-2 foto test
4. Klik **"TAMBAH VILLA"**
5. Tunggu upload selesai
6. Buka tab **"Villa"** untuk lihat hasil

### 6️⃣ Build APK (15 menit)

1. Di FlutLab, klik menu **"Build"**
2. Pilih **"Build APK"**
3. Tunggu build selesai (~15 menit)
4. Download APK
5. Install di Android device

### 7️⃣ Test di Real Device

1. Transfer APK ke Android phone
2. Enable **"Unknown Sources"** di Settings
3. Install APK
4. Buka app
5. Test semua fitur:
   - ✅ Browse villa list
   - ✅ View villa detail
   - ✅ Upload villa dengan foto/video/audio
   - ✅ Play audio description
   - ✅ Play video
   - ✅ YouTube integration

## Troubleshooting Cepat

### ❌ Build Failed
**Solusi**: 
- Check console untuk error detail
- Pastikan `google-services.json` sudah correct
- Tools → Flutter → Clean, lalu rebuild

### ❌ Firebase Error
**Solusi**:
- Verify Firestore & Storage sudah aktif
- Check rules sudah di-set
- Verify package name: `com.villacatalog.dieng`

### ❌ Upload Gagal
**Solusi**:
- Check Storage rules
- Check internet connection
- Check file size (max 10MB recommended)

## Checklist Sebelum Production

Sebelum publish aplikasi, pastikan:

- [ ] Replace Firebase rules dengan production rules (secure)
- [ ] Implement user authentication
- [ ] Test di multiple devices
- [ ] Compress images before upload
- [ ] Add proper error handling
- [ ] Set up Firebase App Check
- [ ] Build signed release APK
- [ ] Test payment flow (jika ada)
- [ ] Prepare privacy policy
- [ ] Prepare terms of service

## Next Steps

Setelah berhasil running, Anda bisa:

1. 📖 Baca [README.md](README.md) untuk overview lengkap
2. 🔧 Customize UI sesuai brand Anda
3. ➕ Tambah fitur dari [TODO.md](TODO.md)
4. 🐛 Report bugs di GitHub Issues
5. 🤝 Contribute - baca [CONTRIBUTING.md](CONTRIBUTING.md)

## Resources

- 📚 [Flutter Documentation](https://flutter.dev/docs)
- 🔥 [Firebase Documentation](https://firebase.google.com/docs)
- 🎨 [Material Design](https://material.io/design)
- 💻 [FlutLab Docs](https://flutlab.io/docs)

## Support

Need help?
- 📧 Create an issue di GitHub
- 💬 Join Flutter Community
- 📖 Read documentation

---

**Selamat coding! 🚀**

Total waktu setup: ~30-45 menit untuk first time
