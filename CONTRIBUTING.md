# Contributing to Dieng Villa Catalog

Terima kasih telah tertarik untuk berkontribusi pada project Dieng Villa Catalog! 🎉

## 🚀 Cara Berkontribusi

### 1. Fork dan Clone
```bash
# Fork repository ini melalui GitHub
# Clone fork Anda
git clone https://github.com/YOUR_USERNAME/dieng-villa-catalog.git
cd dieng-villa-catalog
```

### 2. Buat Branch Baru
```bash
git checkout -b feature/nama-fitur-anda
```

### 3. Setup Development Environment

Ikuti panduan di [README.md](README.md) dan [FIREBASE_SETUP.md](FIREBASE_SETUP.md) untuk setup environment.

### 4. Lakukan Perubahan

- Tulis kode yang clean dan readable
- Ikuti style guide Flutter/Dart
- Tambahkan komentar untuk kode yang kompleks
- Test perubahan Anda secara menyeluruh

### 5. Commit Changes
```bash
git add .
git commit -m "feat: deskripsi singkat fitur yang ditambahkan"
```

**Commit Message Convention:**
- `feat:` - Fitur baru
- `fix:` - Bug fix
- `docs:` - Update dokumentasi
- `style:` - Formatting, white-space, dll
- `refactor:` - Refactoring kode
- `test:` - Menambah test
- `chore:` - Update dependencies, build, dll

### 6. Push ke GitHub
```bash
git push origin feature/nama-fitur-anda
```

### 7. Buat Pull Request

- Buka GitHub repository Anda
- Klik "New Pull Request"
- Pilih branch yang Anda buat
- Berikan deskripsi detail tentang perubahan Anda
- Submit PR

## 📝 Guidelines

### Code Style

- Ikuti [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Gunakan `dartfmt` untuk formatting
- Hindari `print()` di production code (gunakan logging yang proper)
- Nama variabel harus descriptive

### File Structure

Tambahkan file baru sesuai dengan struktur:
```
lib/
├── models/          # Data models
├── screens/         # UI screens
├── services/        # Business logic & Firebase operations
├── widgets/         # Reusable widgets (jika ada)
└── utils/           # Helper functions (jika ada)
```

### Testing

- Test perubahan Anda di FlutLab sebelum PR
- Pastikan build APK berhasil
- Test di real device Android jika memungkinkan

### Dokumentasi

- Update README.md jika ada perubahan signifikan
- Tambahkan komentar untuk fungsi-fungsi kompleks
- Update CHANGELOG.md dengan perubahan Anda

## 🐛 Melaporkan Bug

Jika menemukan bug, buat issue dengan informasi:

1. **Deskripsi Bug**: Apa yang terjadi?
2. **Cara Reproduksi**: Langkah-langkah untuk reproduce bug
3. **Expected Behavior**: Apa yang seharusnya terjadi?
4. **Screenshots**: Jika memungkinkan
5. **Environment**: 
   - Flutter version
   - FlutLab atau local
   - Android version (jika test di device)

## 💡 Mengusulkan Fitur Baru

Buat issue dengan label "enhancement" dan jelaskan:

1. **Fitur yang diusulkan**: Deskripsi detail
2. **Alasan**: Mengapa fitur ini penting?
3. **Use Case**: Contoh penggunaan
4. **Implementation Ideas**: Ide bagaimana implementasinya (opsional)

## ⚠️ Hal yang Perlu Diperhatikan

### Firebase Compatibility

Project ini menggunakan **Firebase versi lama** untuk kompatibilitas dengan FlutLab:
- **JANGAN** update versi Firebase tanpa testing
- **JANGAN** gunakan Firebase BOM
- **JANGAN** gunakan FlutterFire CLI
- Pastikan perubahan Anda tetap kompatibel dengan FlutLab

### Dependencies

Sebelum menambah dependency baru:
1. Pastikan kompatibel dengan FlutLab
2. Test build APK dengan dependency tersebut
3. Dokumentasikan alasan penambahan dependency

## 📞 Pertanyaan?

Jika ada pertanyaan tentang contributing:
- Buat issue dengan label "question"
- Atau hubungi maintainer

## 🙏 Terima Kasih!

Kontribusi Anda sangat berarti untuk project ini. Mari kita bangun aplikasi yang lebih baik bersama-sama! 🚀
