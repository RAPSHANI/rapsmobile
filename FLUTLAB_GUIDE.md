# Panduan Lengkap Menggunakan FlutLab

## Apa itu FlutLab?

FlutLab adalah IDE Flutter online yang memungkinkan Anda develop, test, dan build aplikasi Flutter langsung di browser tanpa perlu install Flutter SDK di komputer.

## Kelebihan FlutLab

✅ Tidak perlu install Flutter SDK di komputer
✅ Bisa coding dari browser di komputer apapun
✅ Ada emulator Android built-in
✅ Bisa build APK langsung
✅ Cocok untuk learning dan prototyping
✅ Gratis untuk project publik

## Langkah-langkah Menggunakan FlutLab

### 1. Registrasi/Login

1. Buka [https://flutlab.io](https://flutlab.io)
2. Klik **"Sign In"** atau **"Get Started"**
3. Login dengan:
   - Google Account (recommended)
   - GitHub Account
   - Email

### 2. Create New Project

Anda punya beberapa opsi:

#### Opsi A: Import dari GitHub

1. Klik **"New Project"**
2. Pilih **"Import from GitHub"**
3. Authorize FlutLab untuk akses GitHub
4. Pilih repository **villa_dieng_catalog**
5. Klik **"Import"**

#### Opsi B: Upload ZIP

1. Di komputer, compress folder project menjadi ZIP
2. Di FlutLab, klik **"New Project"**
3. Pilih **"Upload ZIP"**
4. Upload file ZIP
5. Tunggu upload selesai

#### Opsi C: Copy-Paste Manual

1. Klik **"New Project"**
2. Pilih **"Blank Project"**
3. Copy-paste isi file satu per satu dari project ini

### 3. Struktur FlutLab Interface

```
┌─────────────────────────────────────────────────────┐
│  [File Tree]  │  [Code Editor]  │  [Device Preview] │
│               │                 │                    │
│  - lib/       │  import 'dart'; │   ┌──────────┐   │
│  - android/   │  void main()..  │   │ Android  │   │
│  - assets/    │                 │   │ Emulator │   │
│  pubspec.yaml │                 │   │          │   │
│               │                 │   └──────────┘   │
└─────────────────────────────────────────────────────┘
```

### 4. Install Dependencies

Setelah project terbuka:

1. Buka file `pubspec.yaml`
2. Klik tombol **"Pub Get"** di toolbar atas
3. Atau klik kanan di file tree → **"Pub Get"**
4. Tunggu hingga semua dependencies ter-install (bisa 1-2 menit)

### 5. Setup Firebase

**PENTING**: Sebelum run, pastikan sudah setup Firebase!

1. Download `google-services.json` dari Firebase Console
2. Di FlutLab, klik kanan folder `android/app/`
3. Pilih **"Upload File"**
4. Upload file `google-services.json`
5. Pastikan file masuk ke `android/app/google-services.json`

### 6. Running Project

#### First Run

1. Klik tombol **"Run"** (▶️ play button) di toolbar
2. Akan muncul pilihan device
3. Pilih **"FlutLab Android Emulator"** (default)
4. Klik **"Run"**
5. **First build akan lama** (5-10 menit), tunggu dengan sabar
6. Progress bisa dilihat di console/terminal di bawah

#### Subsequent Runs

Setelah first build, run berikutnya lebih cepat (30 detik - 2 menit)

### 7. Hot Reload

FlutLab support Hot Reload untuk development cepat:

1. Edit code di editor
2. Save file (Ctrl+S atau Cmd+S)
3. Klik icon **"Hot Reload"** (⚡ lightning) atau tekan `r` di console
4. Perubahan akan langsung muncul di emulator

**Catatan**: Hot reload tidak selalu work untuk semua perubahan. Jika tidak work, lakukan **Hot Restart** (tekan `R` di console) atau **Run** ulang.

### 8. Testing Aplikasi

#### Test di Emulator FlutLab

1. Setelah app running, gunakan emulator di panel kanan
2. Anda bisa:
   - Tap/click pada UI
   - Scroll
   - Input text
   - Upload file (dengan limitasi)

#### Test Upload File di Emulator

⚠️ **Limitasi**: FlutLab emulator punya limitasi untuk file picker
- Untuk test upload foto/video, sebaiknya build APK dan test di real device

### 9. Build APK

Setelah development selesai dan siap untuk testing di real device:

1. Klik menu **"Build"** di toolbar
2. Pilih **"Build APK (Android)"**
3. Proses build akan dimulai (bisa 10-20 menit untuk first build)
4. Progress ditampilkan di console
5. Setelah selesai, akan muncul tombol **"Download APK"**
6. Klik download dan save file APK

#### Build APK Tips

- Build APK lebih lama dari running di emulator
- Pastikan tidak ada error di console sebelum build
- Jangan close browser saat build sedang berjalan
- APK yang dihasilkan adalah **debug APK** (belum di-sign untuk release)

### 10. Download & Install APK

1. Setelah download APK selesai
2. Transfer file APK ke Android device via:
   - USB cable
   - Google Drive
   - WhatsApp/Telegram
   - Email
3. Di Android device, enable **"Install from Unknown Sources"**:
   - Settings → Security → Unknown Sources → Enable
4. Buka file APK di device
5. Tap **"Install"**
6. Tunggu instalasi selesai
7. Buka aplikasi

### 11. Debugging

#### Console/Terminal

Di bagian bawah FlutLab ada console yang menampilkan:
- Build output
- Runtime logs
- Errors
- Print statements

#### Common Errors & Solutions

**Error: "Package not found"**
```
Solusi: Klik "Pub Get" untuk install dependencies
```

**Error: "Build failed"**
```
Solusi: 
1. Check console untuk error detail
2. Pastikan syntax benar
3. Pastikan google-services.json sudah ter-upload
4. Clean project: Tools → Flutter → Clean
5. Rebuild
```

**Error: "Out of memory"**
```
Solusi:
1. Refresh browser
2. Close tabs yang tidak perlu
3. Wait beberapa menit
4. Try build lagi
```

### 12. Best Practices di FlutLab

#### DO ✅

- Save file secara berkala (Ctrl+S)
- Commit changes ke GitHub secara regular
- Test di real device sebelum production
- Check console untuk errors
- Use Hot Reload untuk perubahan kecil

#### DON'T ❌

- Jangan close browser saat build APK
- Jangan edit banyak file sekaligus tanpa save
- Jangan build APK terlalu sering (quota limited)
- Jangan ignore warnings di console

### 13. Project Sync dengan GitHub

Untuk backup dan version control:

#### Push ke GitHub

1. Di FlutLab, klik icon **"GitHub"** di toolbar
2. Pilih **"Push to GitHub"**
3. Masukkan commit message
4. Klik **"Push"**

#### Pull dari GitHub

1. Klik icon **"GitHub"**
2. Pilih **"Pull from GitHub"**
3. Perubahan dari GitHub akan di-sync

### 14. FlutLab Limitations

Perlu diketahui limitasi FlutLab:

❌ File picker tidak sempurna di emulator
❌ Beberapa plugin mungkin tidak work di emulator
❌ Performance lebih lambat dari local development
❌ Build APK punya quota (free tier)
❌ Cannot test iOS (hanya Android)

### 15. FlutLab Alternatives

Jika FlutLab tidak cocok, alternatifnya:

1. **DartPad** - Untuk Flutter web simple
2. **Android Studio** - Full IDE (perlu install di komputer)
3. **VS Code** - Lightweight editor (perlu install Flutter SDK)
4. **Zapp.run** - Online Flutter IDE lain

## Workflow Rekomendasi

### Development Phase

1. Code di FlutLab
2. Test di emulator
3. Hot reload untuk quick changes
4. Commit ke GitHub regularly

### Testing Phase

1. Build APK di FlutLab
2. Download APK
3. Install di real Android device
4. Test semua fitur (especially file upload)
5. Fix bugs jika ada

### Production Phase

1. Build release APK (signed)
2. Upload ke Google Play Console
3. atau distribute via alternative channel

## Tips & Tricks

### 1. Faster Development

- Use Hot Reload sebanyak mungkin
- Jangan rebuild kecuali perlu
- Comment out unused imports
- Use `const` widgets untuk performance

### 2. Efficient Building

- Build APK hanya setelah yakin code stable
- Check console error before build
- Clear cache jika build gagal

### 3. File Organization

- Keep files organized di folder structure
- Use clear naming conventions
- Comment complex code

### 4. Resource Management

- Free tier FlutLab punya limitasi
- Don't waste build quota
- Optimize images sebelum upload

## FAQ

**Q: Apakah FlutLab gratis?**
A: Ya, untuk public projects. Private projects perlu subscription.

**Q: Berapa lama build APK?**
A: First build: 10-20 menit. Subsequent builds: 5-10 menit.

**Q: Bisa build iOS?**
A: Tidak, FlutLab hanya support Android build.

**Q: Apakah APK dari FlutLab bisa dipublish ke Play Store?**
A: Debug APK tidak bisa. Perlu build release APK yang di-sign dengan keystore.

**Q: Quota build APK berapa?**
A: Free tier biasanya ada limitasi. Check FlutLab pricing page untuk detail.

## Support

- FlutLab Documentation: [https://flutlab.io/docs](https://flutlab.io/docs)
- FlutLab Community: Discord/Forum
- Contact Support: support@flutlab.io

---

**Happy Coding! 🚀**
