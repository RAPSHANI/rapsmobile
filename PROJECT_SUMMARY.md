# 📱 Dieng Villa Catalog - Project Summary

## 🎯 Overview

**Dieng Villa Catalog** adalah aplikasi mobile Flutter untuk katalog villa di kawasan wisata Dieng. Aplikasi ini memungkinkan pengunjung untuk melihat daftar villa lengkap dengan foto, video, dan informasi detail, serta menyediakan platform bagi pemilik villa untuk mengunggah dan mempromosikan villa mereka.

---

## 🏗️ Arsitektur Aplikasi

### Technology Stack

- **Framework**: Flutter 2.12+ (Dart)
- **Database**: Firebase Cloud Firestore
- **Storage**: Firebase Storage
- **State Management**: StatefulWidget (Simple & Effective)
- **Architecture**: Service-based Architecture

### Project Structure

```
dieng_villa_catalog/
│
├── lib/
│   ├── main.dart                    # Entry point & app configuration
│   ├── models/
│   │   └── villa.dart              # Villa data model
│   ├── screens/
│   │   ├── home_screen.dart        # Main screen with navigation
│   │   ├── villa_list_screen.dart  # Villa listing with Firestore stream
│   │   ├── villa_detail_screen.dart # Detailed villa view with media
│   │   └── partner_screen.dart     # Upload form for villa owners
│   └── services/
│       └── firebase_service.dart   # Firebase operations (CRUD, Upload)
│
├── android/                         # Android configuration
│   ├── app/
│   │   ├── build.gradle            # App-level gradle with Firebase
│   │   ├── google-services.json    # Firebase config (user must replace)
│   │   └── src/main/
│   │       ├── AndroidManifest.xml # Permissions & app config
│   │       └── kotlin/             # MainActivity
│   └── build.gradle                # Project-level gradle
│
├── assets/                          # Static assets
│   ├── images/                     # App images
│   └── icons/                      # App icons
│
└── Documentation/
    ├── README.md                   # Main documentation
    ├── FIREBASE_SETUP.md           # Firebase setup guide
    ├── QUICK_START.md              # Quick start guide
    ├── SAMPLE_DATA.md              # Sample data for testing
    ├── CHANGELOG.md                # Version history
    └── CONTRIBUTING.md             # Contribution guidelines
```

---

## ✨ Features

### 1. Villa Listing (Public)

**Screens**: `VillaListScreen`

**Features**:
- Real-time streaming dari Firestore
- Display villa cards dengan foto, nama, harga, lokasi
- Price formatting (Indonesian Rupiah)
- Capacity badge
- Pull-to-refresh
- Loading & error states
- Empty state dengan helpful message
- Tap card → navigate ke detail

**Firebase Integration**:
- Collection: `villas`
- Stream: `getVillas()` dengan orderBy `createdAt`
- Auto-update ketika data berubah

---

### 2. Villa Detail (Public)

**Screens**: `VillaDetailScreen`

**Features**:
- **Image Gallery**:
  - Main image dengan swipe
  - Thumbnail navigation
  - Cached network images
  - Error & loading placeholders

- **Villa Information**:
  - Name, price, location, capacity
  - Full description
  - Facilities (chips)
  - Owner contact info

- **Media Players**:
  - **Audio Player** (audioplayers package)
    - Play/pause audio description
    - Custom player UI
  
  - **Video Player** (video_player + chewie)
    - Play videos from Firebase Storage
    - Controls: play, pause, seek, fullscreen
    - Aspect ratio adaptive
  
  - **YouTube Player** (youtube_player_flutter)
    - Embedded YouTube videos
    - Auto-extract video ID from URL
    - Full player controls

- **Actions**:
  - Contact owner button
  - Show owner phone number

**Firebase Integration**:
- Read villa document by ID
- Load media URLs from Storage

---

### 3. Partner Upload (Villa Owners)

**Screens**: `PartnerScreen`

**Features**:
- **Form Input**:
  - Villa name (required)
  - Description (multiline, required)
  - Price (number, required)
  - Location (required)
  - Capacity (number, required)
  - Owner name (required)
  - Owner phone (required)
  - YouTube URL (optional)

- **Facilities Management**:
  - Add facility (text input + button)
  - Remove facility (chip with delete)
  - Dynamic list

- **Media Upload**:
  - **Photos** (required):
    - Multiple images picker
    - Preview grid (3 columns)
    - Remove image option
    - Upload to Firebase Storage: `villas/photos/`
  
  - **Video** (optional):
    - File picker for video
    - File name display
    - Upload to Firebase Storage: `villas/videos/`
  
  - **Audio** (optional):
    - File picker for audio
    - File name display
    - Upload to Firebase Storage: `villas/audios/`

- **Form Validation**:
  - Required fields validation
  - Number format validation
  - Minimum 1 photo required
  - Form state management

- **Upload Process**:
  1. Validate form
  2. Upload photos to Storage → get URLs
  3. Upload video (if selected) → get URL
  4. Upload audio (if selected) → get URL
  5. Create Villa object with all data
  6. Save to Firestore collection `villas`
  7. Show success message
  8. Clear form

- **Loading State**:
  - Show progress indicator during upload
  - Disable form during upload
  - Success/error snackbar

**Firebase Integration**:
- Upload: `uploadFile()`, `uploadMultipleFiles()`
- Save: `addVilla()`
- Collections: `villas`
- Storage paths: `villas/photos/`, `villas/videos/`, `villas/audios/`

---

## 🔥 Firebase Setup

### Firestore Database

**Collection**: `villas`

**Document Structure**:
```javascript
{
  name: string,              // "Villa Dieng Indah"
  description: string,       // Long text
  price: number,            // 500000
  photoUrls: array<string>, // ["https://...", "https://..."]
  videoUrl: string?,        // "https://..." or null
  audioUrl: string?,        // "https://..." or null
  youtubeUrl: string?,      // "https://youtube.com/..." or null
  location: string,         // "Dieng Kulon, Banjarnegara"
  capacity: number,         // 6
  facilities: array<string>, // ["WiFi", "TV", ...]
  createdAt: timestamp,     // Auto-generated
  ownerName: string,        // "Budi Santoso"
  ownerPhone: string        // "081234567890"
}
```

**Indexes**: 
- `createdAt` (descending) - for ordering

**Rules** (Test Mode):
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

### Firebase Storage

**Structure**:
```
/villas/
  ├── photos/
  │   ├── {timestamp}_{filename}.jpg
  │   ├── {timestamp}_{filename}.jpg
  │   └── ...
  ├── videos/
  │   ├── {timestamp}_{filename}.mp4
  │   └── ...
  └── audios/
      ├── {timestamp}_{filename}.mp3
      └── ...
```

**File Naming**: `{millisecondsSinceEpoch}_{originalFilename}`

**Rules** (Test Mode):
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

---

## 📦 Dependencies

### Firebase (Old Versions - FlutLab Compatible)
```yaml
firebase_core: ^1.24.0          # Core Firebase SDK
cloud_firestore: ^3.5.1         # Firestore database
firebase_storage: ^10.3.11      # File storage
```

### Media & UI
```yaml
image_picker: ^0.8.6            # Pick images
file_picker: ^5.2.5             # Pick files (video, audio)
cached_network_image: ^3.2.3    # Cached images
video_player: ^2.4.10           # Video playback
chewie: ^1.4.0                  # Video player UI
youtube_player_flutter: ^8.1.2  # YouTube player
audioplayers: ^3.0.1            # Audio playback
```

### Utilities
```yaml
path: ^1.8.2                    # File path operations
intl: ^0.17.0                   # Internationalization (currency)
```

### Why Old Versions?

✅ **FlutLab Compatibility**: FlutLab menggunakan build system tertentu yang lebih kompatibel dengan Firebase SDK versi lama

✅ **No BOM**: Versi lama tidak memerlukan Firebase BOM yang kadang menyebabkan conflict di FlutLab

✅ **No FlutterFire CLI**: Tidak perlu konfigurasi kompleks dengan CLI, setup manual lebih stabil

✅ **Proven Stable**: Versi-versi ini sudah teruji stabil di environment FlutLab

---

## 🎨 UI/UX Design

### Design System

**Colors**:
- Primary: `#1976D2` (Blue)
- Accent: `#64B5F6` (Light Blue)
- Background: `#F5F5F5` (Light Gray)
- Text: `#212121` (Dark Gray)
- Error: `#F44336` (Red)

**Typography**:
- Title: 24sp, Bold
- Subtitle: 20sp, Bold
- Body: 16sp, Regular
- Caption: 14sp, Regular

**Components**:
- Cards: Rounded corners (12px), Shadow (elevation 2)
- Buttons: Rounded (8px), Padding (12-16px)
- Images: Rounded corners (12px)
- Chips: Rounded (20px), Light background

### Navigation

**Bottom Navigation**:
1. **Villa** Tab → `VillaListScreen`
2. **Partner** Tab → `PartnerScreen`

**Push Navigation**:
- Villa Card → Villa Detail (with back button)

---

## 🔐 Security Considerations

### Current (Development/Test Mode)

⚠️ **Warning**: Rules saat ini open untuk semua (test mode)
- Siapa saja bisa read/write Firestore
- Siapa saja bisa upload/download Storage
- **JANGAN** digunakan untuk production!

### Recommended (Production)

**Firestore Rules**:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /villas/{villaId} {
      allow read: if true;                    // Public read
      allow create: if request.auth != null;  // Authenticated write
      allow update, delete: if request.auth != null 
        && request.auth.uid == resource.data.ownerId;  // Owner only
    }
  }
}
```

**Storage Rules**:
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /villas/{allPaths=**} {
      allow read: if true;                    // Public read
      allow write: if request.auth != null;   // Authenticated write
    }
  }
}
```

**Additional Security**:
1. Implement Firebase Authentication
2. Add `ownerId` field ke villa documents
3. Validate input di backend (Cloud Functions)
4. Rate limiting untuk prevent abuse
5. File size limits di Storage rules

---

## 🧪 Testing

### Manual Testing Checklist

**Villa List**:
- [ ] Empty state muncul saat belum ada data
- [ ] Loading indicator muncul saat fetch data
- [ ] Villa cards muncul dengan benar
- [ ] Price format sesuai (Rupiah)
- [ ] Pull-to-refresh works
- [ ] Tap card navigate ke detail

**Villa Detail**:
- [ ] All data ditampilkan dengan benar
- [ ] Image gallery works (swipe, thumbnails)
- [ ] Audio player play/pause works
- [ ] Video player works dengan controls
- [ ] YouTube player works
- [ ] Contact button shows phone number

**Partner Upload**:
- [ ] Form validation works untuk required fields
- [ ] Number fields hanya accept numbers
- [ ] Photo picker works (multiple)
- [ ] Video picker works
- [ ] Audio picker works
- [ ] Facility add/remove works
- [ ] Upload process shows loading
- [ ] Success message muncul
- [ ] Data tersimpan di Firestore
- [ ] Files ter-upload ke Storage
- [ ] Form clear setelah success

**Error Handling**:
- [ ] No internet → error message
- [ ] Firebase error → user-friendly message
- [ ] File upload failed → retry atau error message

---

## 📊 Performance Optimizations

### Implemented

1. **Cached Network Images**: 
   - Images di-cache untuk load lebih cepat
   - Reduce bandwidth usage

2. **Stream Efficiency**:
   - Firestore stream hanya subscribe ketika screen active
   - Auto-unsubscribe saat dispose

3. **Image Compression** (Optional - dapat ditambahkan):
   - Compress images sebelum upload
   - Save storage & bandwidth

### Future Improvements

1. **Lazy Loading**: Load images on-demand
2. **Pagination**: Load villas in batches
3. **Image Thumbnails**: Generate thumbnails untuk list view
4. **Video Compression**: Compress videos before upload
5. **Caching Strategy**: Offline support dengan local cache

---

## 🚀 Deployment

### Build APK di FlutLab

1. Pastikan `google-services.json` sudah correct
2. Menu Build → Build APK
3. Tunggu 5-10 menit
4. Download APK

### Build Locally (Alternative)

```bash
flutter clean
flutter pub get
flutter build apk --release
```

APK location: `build/app/outputs/flutter-apk/app-release.apk`

### Distribution

**Option 1: Manual Distribution**
- Share APK via WhatsApp, Drive, dll
- Users enable "Install from unknown sources"

**Option 2: Google Play Store**
- Buat developer account ($25 one-time)
- Upload APK/AAB ke Play Console
- Follow submission guidelines
- Publish (review 1-3 hari)

**Option 3: Alternative App Stores**
- Amazon App Store
- Samsung Galaxy Store
- Aptoide, dll

---

## 🔮 Future Enhancements

### Priority 1 (High Impact)

1. **Authentication**:
   - Firebase Auth (Email/Google)
   - Partner-only upload
   - User profiles

2. **Edit & Delete**:
   - Owner bisa edit villa mereka
   - Owner bisa delete villa
   - Confirmation dialogs

3. **Search & Filter**:
   - Search by name
   - Filter by price range
   - Filter by capacity
   - Sort options

### Priority 2 (Medium Impact)

4. **Rating & Reviews**:
   - Users bisa rate villa
   - Write reviews
   - Display average rating

5. **Booking System**:
   - Check availability
   - Make reservation
   - Payment integration

6. **Maps Integration**:
   - Show villa location on map
   - Directions to villa
   - Nearby attractions

### Priority 3 (Nice to Have)

7. **Push Notifications**:
   - New villa alerts
   - Booking confirmations
   - Promotions

8. **Admin Dashboard**:
   - Approve/reject villas
   - Manage users
   - Analytics

9. **Multi-language**:
   - Indonesian / English
   - Localization

10. **Dark Mode**:
    - Theme switching
    - Persistent preference

---

## 📞 Support & Contribution

### Documentation
- 📖 [README.md](README.md) - Main documentation
- 🚀 [QUICK_START.md](QUICK_START.md) - Quick start guide
- 🔥 [FIREBASE_SETUP.md](FIREBASE_SETUP.md) - Firebase setup
- 📊 [SAMPLE_DATA.md](SAMPLE_DATA.md) - Sample data
- 🤝 [CONTRIBUTING.md](CONTRIBUTING.md) - How to contribute

### Contact
- Create issue di GitHub repository
- Email: [your-email@example.com]

### Contributing
Kontribusi sangat diterima! Lihat [CONTRIBUTING.md](CONTRIBUTING.md) untuk guidelines.

---

## 📄 License

MIT License - Lihat [LICENSE](LICENSE) untuk details.

Project ini dibuat untuk tujuan edukasi.

---

## 👨‍💻 Credits

Developed as a campus project for learning:
- Flutter mobile development
- Firebase integration (Firestore & Storage)
- Media handling (images, videos, audio)
- Form validation & state management
- FlutLab environment compatibility

---

**Version**: 1.0.0  
**Last Updated**: November 29, 2025  
**Status**: ✅ Production Ready (for educational use)

---

🎉 **Happy Coding!**
