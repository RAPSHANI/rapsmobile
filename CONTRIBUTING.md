# Contributing to Villa Dieng Catalog

Terima kasih atas minat Anda untuk berkontribusi pada Villa Dieng Catalog! 🎉

## Cara Berkontribusi

### 1. Fork Repository
Fork repository ini ke akun GitHub Anda.

### 2. Clone Repository
```bash
git clone https://github.com/your-username/villa-dieng-catalog.git
cd villa-dieng-catalog
```

### 3. Buat Branch Baru
```bash
git checkout -b feature/nama-fitur-anda
```

### 4. Lakukan Perubahan
- Edit code sesuai kebutuhan
- Pastikan code mengikuti style guide
- Test perubahan Anda

### 5. Commit Changes
```bash
git add .
git commit -m "Add: deskripsi perubahan Anda"
```

### 6. Push ke GitHub
```bash
git push origin feature/nama-fitur-anda
```

### 7. Buat Pull Request
Buat Pull Request dari branch Anda ke branch `main` di repository utama.

## Code Style Guide

### Dart/Flutter
- Gunakan `dart format` untuk formatting
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Gunakan meaningful variable names
- Tambahkan comments untuk complex logic

### Commit Messages
Format: `[Type]: Description`

Types:
- `Add`: Menambahkan fitur baru
- `Fix`: Memperbaiki bug
- `Update`: Mengupdate fitur yang sudah ada
- `Remove`: Menghapus code/fitur
- `Refactor`: Refactoring code
- `Docs`: Update documentation

Contoh:
```
Add: WhatsApp integration for contact feature
Fix: Image loading error in villa detail
Update: Improve upload performance
```

## Testing

Sebelum submit Pull Request, pastikan:
- [ ] Code bisa di-compile tanpa error
- [ ] Tidak ada linter warnings
- [ ] Fitur baru sudah di-test di emulator
- [ ] Fitur baru sudah di-test di real device
- [ ] Firebase integration masih berfungsi

## Fitur yang Dibutuhkan

Lihat [TODO.md](TODO.md) atau [Issues](https://github.com/your-repo/issues) untuk daftar fitur yang dibutuhkan.

Priority tinggi:
1. User Authentication
2. Search & Filter
3. Booking System
4. WhatsApp Integration
5. Rating & Review

## Pelaporan Bug

Jika menemukan bug:
1. Check apakah bug sudah dilaporkan di [Issues](https://github.com/your-repo/issues)
2. Jika belum, buat Issue baru dengan template:

```
**Bug Description**
Deskripsi singkat bug

**Steps to Reproduce**
1. Step 1
2. Step 2
3. Bug terjadi

**Expected Behavior**
Apa yang seharusnya terjadi

**Actual Behavior**
Apa yang sebenarnya terjadi

**Screenshots**
(jika ada)

**Environment**
- Device: (e.g., Samsung Galaxy S21)
- Android Version: (e.g., Android 12)
- App Version: (e.g., 1.0.0)
```

## Feature Request

Untuk request fitur baru:
1. Buat Issue dengan label `enhancement`
2. Jelaskan fitur yang diinginkan
3. Jelaskan use case dan manfaatnya

## Questions?

Jika ada pertanyaan, silakan:
- Buat Issue dengan label `question`
- Atau contact via email

---

Terima kasih atas kontribusi Anda! 🙏
