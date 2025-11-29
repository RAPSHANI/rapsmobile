# 📊 Sample Data untuk Testing

File ini berisi contoh data villa yang bisa digunakan untuk testing aplikasi.

## 🏠 Villa Sample 1: Villa Dieng Indah

**Data untuk Form Partner:**

```
Nama Villa: Villa Dieng Indah
Deskripsi: Villa nyaman dengan pemandangan pegunungan Dieng yang indah. 
Dilengkapi dengan ruang tamu luas, dapur lengkap, dan kamar tidur yang cozy. 
Cocok untuk liburan keluarga atau gathering teman-teman.

Harga per Malam: 500000
Lokasi: Dieng Kulon, Banjarnegara
Kapasitas: 6

Fasilitas (tambahkan satu per satu):
- WiFi
- Dapur Lengkap
- TV
- Air Panas
- Parkir
- Pemanas Ruangan

Link YouTube (opsional): https://www.youtube.com/watch?v=dQw4w9WgXcQ

Nama Pemilik: Budi Santoso
Nomor Telepon: 081234567890
```

**Upload:**
- Minimal 1 foto villa (ambil dari galeri atau kamera)
- Video (opsional)
- Audio deskripsi (opsional)

---

## 🏠 Villa Sample 2: Villa Sunrise Dieng

**Data untuk Form Partner:**

```
Nama Villa: Villa Sunrise Dieng
Deskripsi: Villa modern dengan view sunrise terbaik di Dieng. 
Terletak di lokasi strategis dekat dengan kawah Sikidang dan telaga warna. 
Fasilitas lengkap untuk kenyamanan Anda.

Harga per Malam: 750000
Lokasi: Dieng Wetan, Wonosobo
Kapasitas: 8

Fasilitas:
- WiFi High Speed
- Smart TV
- Dapur Modern
- Water Heater
- Balkon Luas
- BBQ Area
- 3 Kamar Tidur
- 2 Kamar Mandi

Link YouTube (opsional): https://www.youtube.com/watch?v=dQw4w9WgXcQ

Nama Pemilik: Siti Rahayu
Nomor Telepon: 082345678901
```

---

## 🏠 Villa Sample 3: Villa Budget Dieng

**Data untuk Form Partner:**

```
Nama Villa: Villa Budget Dieng
Deskripsi: Villa sederhana dengan harga terjangkau, cocok untuk backpacker 
atau budget traveler. Lokasi dekat dengan pasar dan tempat wisata utama Dieng.

Harga per Malam: 250000
Lokasi: Dieng Tengah, Banjarnegara
Kapasitas: 4

Fasilitas:
- Dapur Sederhana
- Kamar Mandi Dalam
- Tempat Parkir
- Air Hangat

Link YouTube (opsional): 

Nama Pemilik: Ahmad Hidayat
Nomor Telepon: 083456789012
```

---

## 🏠 Villa Sample 4: Villa Premium Dieng Plateau

**Data untuk Form Partner:**

```
Nama Villa: Villa Premium Dieng Plateau
Deskripsi: Villa mewah dengan fasilitas premium dan pemandangan spektakuler. 
Dilengkapi dengan jacuzzi, fireplace, dan interior modern minimalis. 
Perfect untuk honeymoon atau special occasion.

Harga per Malam: 1500000
Lokasi: Dieng Plateau, Wonosobo
Kapasitas: 10

Fasilitas:
- Jacuzzi Outdoor
- Fireplace
- WiFi Fiber Optic
- 4K Smart TV
- Sound System
- Dapur Premium
- 4 Kamar Tidur
- 3 Kamar Mandi
- Private Garden
- Mountain View
- 24/7 Security

Link YouTube (opsional): https://www.youtube.com/watch?v=dQw4w9WgXcQ

Nama Pemilik: Rina Permatasari
Nomor Telepon: 084567890123
```

---

## 📝 Tips Testing

### 1. Test dengan Data Bertahap

Mulai dengan 1-2 villa dulu untuk memastikan sistem berjalan baik, baru tambah lebih banyak.

### 2. Test Upload Media

- **Foto**: Upload 2-3 foto per villa untuk test gallery
- **Video**: Test dengan video kecil dulu (< 20MB) untuk cepat
- **Audio**: Record audio deskripsi singkat (30-60 detik)

### 3. Test Berbagai Harga

Upload villa dengan harga berbeda untuk test sorting dan formatting:
- Budget: 100.000 - 300.000
- Medium: 300.000 - 700.000
- Premium: 700.000 - 1.500.000
- Luxury: > 1.500.000

### 4. Test Kapasitas Berbeda

- Small: 2-4 orang
- Medium: 4-6 orang
- Large: 6-10 orang
- Extra Large: > 10 orang

### 5. Verifikasi di Firebase Console

Setelah upload, cek:
1. **Firestore Database** → Collection `villas` → Lihat dokumen
2. **Storage** → Folder `villas/` → Lihat file yang terupload
3. Pastikan semua data tersimpan dengan benar

---

## 🔍 Data Validation Checklist

Saat testing, pastikan:

- [ ] Nama villa wajib diisi
- [ ] Deskripsi wajib diisi
- [ ] Harga harus angka valid
- [ ] Lokasi wajib diisi
- [ ] Kapasitas harus angka valid
- [ ] Minimal 1 foto harus diupload
- [ ] Nama pemilik wajib diisi
- [ ] Nomor telepon wajib diisi
- [ ] Fasilitas bisa ditambah/dihapus
- [ ] Video & audio opsional (tidak wajib)
- [ ] YouTube URL opsional

---

## 🎨 Rekomendasi Foto untuk Testing

Jika tidak punya foto villa asli, gunakan:

1. **Pixabay** (Free): https://pixabay.com/
   - Search: "mountain house", "villa", "cabin"
   
2. **Unsplash** (Free): https://unsplash.com/
   - Search: "villa", "house mountain", "cozy interior"

3. **Pexels** (Free): https://pexels.com/
   - Search: "vacation home", "mountain villa"

**Tips**: Download 3-4 foto berbeda untuk setiap villa agar gallery menarik.

---

## 🎥 Rekomendasi Video untuk Testing

Untuk testing video player:

1. **YouTube**: 
   - Cari "Dieng tour" atau "Dieng villa"
   - Copy URL dan paste di field YouTube URL

2. **Video Pendek**:
   - Record video singkat (10-30 detik) dari kamera HP
   - Atau gunakan video sample dari storage

---

## 🔊 Rekomendasi Audio untuk Testing

Untuk testing audio deskripsi:

1. **Record Sendiri**:
   - Gunakan voice recorder di HP
   - Baca deskripsi villa dengan jelas
   - Durasi: 30-60 detik
   - Format: MP3 atau M4A

2. **Text to Speech** (alternatif):
   - Gunakan tools online untuk convert text ke audio
   - Contoh: Google Text-to-Speech, Natural Readers

---

## 🎉 Ready to Test!

Gunakan sample data di atas untuk populate aplikasi Anda dan test semua fitur!

**Happy Testing! 🚀**
