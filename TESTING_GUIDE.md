# 🧪 Testing Guide - Dieng Villa Catalog

Panduan lengkap untuk testing aplikasi Dieng Villa Catalog.

## 📋 Testing Checklist Overview

- [ ] **Setup Testing** - Firebase & FlutLab setup
- [ ] **Unit Testing** - Individual components
- [ ] **Integration Testing** - Features end-to-end
- [ ] **UI/UX Testing** - User interface & experience
- [ ] **Performance Testing** - Speed & responsiveness
- [ ] **Error Handling** - Edge cases & errors
- [ ] **Security Testing** - Data security & permissions

---

## 1️⃣ Setup Testing

### Prerequisites Verification

**Before starting, verify:**

```bash
✅ Firebase Project dibuat
✅ Firestore Database aktif
✅ Firebase Storage aktif
✅ google-services.json sudah di-upload ke FlutLab
✅ APK berhasil di-build
✅ APK ter-install di device Android
```

### Initial App Launch Test

1. **Install APK di device**
2. **Launch aplikasi**
3. **Verify:**
   - [ ] App opens without crash
   - [ ] Splash screen tampil (if any)
   - [ ] Bottom navigation visible
   - [ ] Default tab: "Villa" active

**Expected Result**: App launches successfully dengan 2 tabs: Villa & Partner

---

## 2️⃣ Villa List Screen Testing

### Test Case 2.1: Empty State

**Scenario**: No villas in database

**Steps**:
1. Open app (pastikan Firestore kosong)
2. Navigate to "Villa" tab

**Expected Result**:
- [ ] Empty state icon (villa outline) ditampilkan
- [ ] Text: "Belum ada villa"
- [ ] Subtitle: "Silakan tambahkan villa melalui menu Partner"
- [ ] No loading indicator stuck

---

### Test Case 2.2: Loading State

**Scenario**: Fetching data from Firestore

**Steps**:
1. Clear app data atau reinstall
2. Open app dengan internet connection
3. Observe initial load

**Expected Result**:
- [ ] CircularProgressIndicator muncul
- [ ] Loading tidak lebih dari 3-5 detik (dengan good connection)
- [ ] Transition smooth dari loading ke content

---

### Test Case 2.3: Villa List Display

**Scenario**: Multiple villas exist

**Preparation**: Upload 3-5 villas via Partner tab

**Steps**:
1. Open "Villa" tab
2. Scroll through list

**Verify Each Villa Card**:
- [ ] Foto villa tampil (atau placeholder jika gagal)
- [ ] Nama villa tampil
- [ ] Lokasi dengan icon location
- [ ] Deskripsi (max 2 lines, ellipsis)
- [ ] Harga dalam format Rupiah (Rp 500.000/malam)
- [ ] Kapasitas dengan icon people
- [ ] Card shadow & rounded corners
- [ ] Tap area responsive

---

### Test Case 2.4: Pull to Refresh

**Steps**:
1. Di Villa list, swipe down dari top
2. Pull-to-refresh indicator muncul
3. Release

**Expected Result**:
- [ ] Refresh indicator animasi
- [ ] Data reload dari Firestore
- [ ] New villas muncul (jika ada)
- [ ] Smooth animation

---

### Test Case 2.5: Navigation to Detail

**Steps**:
1. Tap pada villa card

**Expected Result**:
- [ ] Navigate ke Villa Detail screen
- [ ] Transition animation smooth
- [ ] Back button di AppBar
- [ ] Detail data match dengan card yang di-tap

---

## 3️⃣ Villa Detail Screen Testing

### Test Case 3.1: Basic Information Display

**Steps**:
1. Open villa detail

**Verify**:
- [ ] Nama villa (besar, bold)
- [ ] Harga per malam (format Rupiah, blue color)
- [ ] Lokasi dengan icon
- [ ] Kapasitas dengan icon
- [ ] Deskripsi lengkap
- [ ] Facilities (chips)
- [ ] Owner name & phone
- [ ] "Hubungi Pemilik" button

---

### Test Case 3.2: Image Gallery

**Scenario**: Villa dengan multiple photos

**Steps**:
1. Open detail
2. View main image
3. Tap thumbnails

**Verify**:
- [ ] Main image tampil full width
- [ ] Thumbnails di bawah (horizontal scroll)
- [ ] Tap thumbnail → change main image
- [ ] Selected thumbnail highlighted (blue border)
- [ ] Images cached (2nd view faster)
- [ ] Placeholder saat loading
- [ ] Error icon jika image gagal load

**Edge Cases**:
- [ ] Villa dengan 1 foto: No thumbnails shown
- [ ] Villa tanpa foto: Placeholder icon

---

### Test Case 3.3: Audio Player

**Scenario**: Villa dengan audio description

**Steps**:
1. Open detail villa yang punya audio
2. Tap play button

**Verify**:
- [ ] Play icon changes to pause
- [ ] Audio mulai playing
- [ ] Text changes to "Sedang diputar..."
- [ ] Tap pause → audio stops
- [ ] Icon changes back to play

**Edge Cases**:
- [ ] Villa tanpa audio: Audio section tidak muncul
- [ ] Audio URL invalid: Handle error gracefully

---

### Test Case 3.4: Video Player (Firebase Storage)

**Scenario**: Villa dengan video dari Storage

**Steps**:
1. Open detail villa yang punya video
2. Video player ditampilkan
3. Tap play button

**Verify**:
- [ ] Video player initialized
- [ ] Controls visible (play, pause, seek bar)
- [ ] Tap play → video plays
- [ ] Seek bar works
- [ ] Fullscreen button works
- [ ] Volume control works

**Edge Cases**:
- [ ] Villa tanpa video: Video section tidak muncul
- [ ] Video belum load: Show loading indicator
- [ ] Video error: Show error message

---

### Test Case 3.5: YouTube Player

**Scenario**: Villa dengan YouTube link

**Steps**:
1. Open detail villa yang punya YouTube URL
2. YouTube player ditampilkan
3. Tap play

**Verify**:
- [ ] YouTube player embedded
- [ ] Video thumbnail loads
- [ ] Tap play → video plays di YouTube player
- [ ] YouTube controls work
- [ ] Fullscreen available

**Edge Cases**:
- [ ] Invalid YouTube URL: Handle error
- [ ] YouTube video deleted: Show error

---

### Test Case 3.6: Contact Owner

**Steps**:
1. Scroll to bottom
2. Tap "Hubungi Pemilik" button

**Expected Result**:
- [ ] Snackbar muncul
- [ ] Display: "Hubungi: {owner_phone}"
- [ ] Phone number correct

**Future Enhancement**: Open dialer or WhatsApp

---

## 4️⃣ Partner Screen Testing

### Test Case 4.1: Form Display

**Steps**:
1. Navigate to "Partner" tab

**Verify Form Fields**:
- [ ] Info card di top
- [ ] Nama Villa (text field, required)
- [ ] Deskripsi (multiline, required)
- [ ] Harga (number, required)
- [ ] Lokasi (text, required)
- [ ] Kapasitas (number, required)
- [ ] Fasilitas section
- [ ] Photo upload section
- [ ] Video upload section
- [ ] YouTube URL (text, optional)
- [ ] Audio upload section
- [ ] Owner name (text, required)
- [ ] Owner phone (text, required)
- [ ] Submit button: "Tambahkan Villa"

---

### Test Case 4.2: Form Validation

**Test Required Fields**:

**Steps**:
1. Leave all fields empty
2. Tap "Tambahkan Villa"

**Expected Result**:
- [ ] Validation errors shown
- [ ] "Nama villa harus diisi"
- [ ] "Deskripsi harus diisi"
- [ ] "Harga harus diisi"
- [ ] "Lokasi harus diisi"
- [ ] "Kapasitas harus diisi"
- [ ] "Nama pemilik harus diisi"
- [ ] "Nomor telepon harus diisi"
- [ ] Snackbar: "Minimal upload 1 foto villa"

**Test Number Validation**:

**Steps**:
1. Input "abc" di field Harga
2. Input "xyz" di field Kapasitas

**Expected Result**:
- [ ] Error: "Harga harus berupa angka"
- [ ] Error: "Kapasitas harus berupa angka"

---

### Test Case 4.3: Facility Management

**Add Facility**:

**Steps**:
1. Input "WiFi" di facility field
2. Tap "+" button

**Expected Result**:
- [ ] Chip dengan text "WiFi" muncul
- [ ] Input field cleared
- [ ] Can add multiple facilities

**Remove Facility**:

**Steps**:
1. Tap "X" icon di chip

**Expected Result**:
- [ ] Chip removed from list
- [ ] Facilities updated

---

### Test Case 4.4: Photo Upload

**Single Photo**:

**Steps**:
1. Tap "Pilih Foto"
2. Select 1 foto dari galeri
3. Confirm

**Expected Result**:
- [ ] Image picker opens
- [ ] Selected image preview di grid
- [ ] Grid shows 1 image
- [ ] Remove button (X) di corner

**Multiple Photos**:

**Steps**:
1. Tap "Pilih Foto" lagi
2. Select 2-3 more photos

**Expected Result**:
- [ ] Multiple selection works
- [ ] All images di preview grid (3 columns)
- [ ] Each image punya remove button

**Remove Photo**:

**Steps**:
1. Tap "X" di image preview

**Expected Result**:
- [ ] Image removed dari preview
- [ ] Grid updates

**Edge Case - Large Photos**:
- [ ] Large image (5MB+) still uploadable
- [ ] Consider adding size validation

---

### Test Case 4.5: Video Upload

**Steps**:
1. Tap "Pilih Video"
2. Select video dari storage
3. Confirm

**Expected Result**:
- [ ] File picker opens
- [ ] Selected video filename shown
- [ ] Check icon + filename
- [ ] Remove button (X) available

**Remove Video**:

**Steps**:
1. Tap "X" button

**Expected Result**:
- [ ] Video removed
- [ ] Back to "Pilih Video" state

---

### Test Case 4.6: Audio Upload

**Steps**:
1. Tap "Pilih Audio"
2. Select audio file
3. Confirm

**Expected Result**:
- [ ] File picker opens
- [ ] Selected audio filename shown
- [ ] Check icon + filename
- [ ] Remove button available

---

### Test Case 4.7: Form Submission - Success

**Steps**:
1. Fill all required fields dengan data valid:
   - Nama: "Villa Test"
   - Deskripsi: "Test villa upload"
   - Harga: "100000"
   - Lokasi: "Dieng"
   - Kapasitas: "4"
   - Upload 1 foto
   - Owner name: "Test Owner"
   - Owner phone: "081234567890"
2. Tap "Tambahkan Villa"

**Expected Result**:
- [ ] Loading indicator muncul
- [ ] Text: "Mengunggah data villa..."
- [ ] Form disabled during upload
- [ ] Upload process:
   1. Photos upload ke Storage
   2. Video upload (if any)
   3. Audio upload (if any)
   4. Data save ke Firestore
- [ ] Success snackbar (green): "Villa berhasil ditambahkan!"
- [ ] Form cleared setelah success
- [ ] All fields reset
- [ ] Photos preview cleared

**Verification in Firebase**:
1. Open Firebase Console → Firestore
2. Check collection "villas"
3. New document should exist
4. All fields populated correctly

5. Open Firebase Console → Storage
6. Check folders: villas/photos
7. Image files should exist

**Verification in App**:
1. Navigate to "Villa" tab
2. New villa should appear in list
3. Tap villa → detail should show all data

---

### Test Case 4.8: Form Submission - Network Error

**Steps**:
1. Turn off WiFi & mobile data
2. Fill form completely
3. Tap "Tambahkan Villa"

**Expected Result**:
- [ ] Upload attempt
- [ ] Error after timeout
- [ ] Error snackbar (red): "Error: [error message]"
- [ ] Form not cleared (data preserved)
- [ ] User can retry after reconnecting

---

## 5️⃣ Performance Testing

### Test Case 5.1: App Launch Time

**Steps**:
1. Force close app
2. Open app
3. Measure time to first meaningful paint

**Expected Result**:
- [ ] Launch < 3 seconds (cold start)
- [ ] Launch < 1 second (warm start)

---

### Test Case 5.2: List Scrolling Performance

**Scenario**: 20+ villas in list

**Steps**:
1. Scroll quickly through list
2. Fling gesture

**Expected Result**:
- [ ] Smooth scrolling (60fps)
- [ ] No jank or stuttering
- [ ] Images load progressively
- [ ] Cached images load instantly

---

### Test Case 5.3: Image Loading Performance

**Steps**:
1. Open villa detail
2. Observe image loading

**Expected Result**:
- [ ] Placeholder shown immediately
- [ ] Image fades in smoothly
- [ ] No white flashes
- [ ] 2nd visit: instant load (cached)

---

### Test Case 5.4: Upload Performance

**Test with Different File Sizes**:

| File Type | Size | Expected Time |
|-----------|------|---------------|
| Small photo (< 1MB) | 500KB | < 5 sec |
| Medium photo (1-3MB) | 2MB | < 10 sec |
| Large photo (3-5MB) | 4MB | < 20 sec |
| Small video (< 10MB) | 8MB | < 30 sec |
| Medium video (10-50MB) | 30MB | < 2 min |

**Note**: Waktu bergantung pada koneksi internet

---

## 6️⃣ Error Handling Testing

### Test Case 6.1: No Internet Connection

**Steps**:
1. Turn off WiFi & mobile data
2. Open app

**Expected Result**:
- [ ] Error state di Villa list
- [ ] Error icon + message
- [ ] "Terjadi kesalahan"
- [ ] Can retry dengan pull-to-refresh

---

### Test Case 6.2: Firestore Error

**Simulation**: Change Firestore rules to deny read

**Expected Result**:
- [ ] Error state shown
- [ ] User-friendly error message
- [ ] No app crash

**Restore**: Change rules back to allow read

---

### Test Case 6.3: Storage Upload Error

**Simulation**: Firestore active, Storage disabled

**Steps**:
1. Try upload villa dengan foto

**Expected Result**:
- [ ] Upload fails gracefully
- [ ] Error message shown
- [ ] Form data not lost
- [ ] User can retry

---

### Test Case 6.4: Invalid Data

**Test**: Upload villa dengan invalid YouTube URL

**Steps**:
1. Input: "not-a-valid-url"
2. Submit form

**Expected Result**:
- [ ] Villa created (YouTube optional)
- [ ] YouTube player di detail tidak muncul atau show error
- [ ] Other data displayed correctly

---

## 7️⃣ UI/UX Testing

### Test Case 7.1: Responsive Design

**Test on Different Screen Sizes**:

- [ ] Small phone (5" - 320dp width)
- [ ] Medium phone (6" - 360dp width)
- [ ] Large phone (6.5" - 400dp width)
- [ ] Tablet (7-10")

**Verify**:
- [ ] No text cutoff
- [ ] Images scale properly
- [ ] Buttons accessible
- [ ] Scrollable where needed

---

### Test Case 7.2: Orientation Change

**Steps**:
1. Rotate device portrait → landscape
2. Rotate back

**Expected Result**:
- [ ] Layout adapts
- [ ] No data loss
- [ ] State preserved
- [ ] No crash

---

### Test Case 7.3: Accessibility

**Font Size**:

**Steps**:
1. Android Settings → Display → Font Size → Largest
2. Open app

**Expected Result**:
- [ ] Text readable
- [ ] No text overflow
- [ ] Layout still usable

---

## 8️⃣ Security Testing

### Test Case 8.1: SQL Injection

**Steps**:
1. Input: `'; DROP TABLE villas; --` di nama villa
2. Submit

**Expected Result**:
- [ ] Stored as plain text (Firestore handles escaping)
- [ ] No security breach
- [ ] No data loss

---

### Test Case 8.2: File Upload Validation

**Test**: Upload non-image file sebagai foto

**Steps**:
1. Try select .txt file

**Expected Result**:
- [ ] Image picker hanya show images
- [ ] File type validation

**Future Enhancement**: Add file type & size validation

---

## 9️⃣ Regression Testing

**After Any Code Change**:

Run these critical tests:

1. [ ] App launches successfully
2. [ ] Villa list loads
3. [ ] Can open villa detail
4. [ ] Can upload new villa
5. [ ] Uploaded villa appears in list
6. [ ] All media players work

---

## 🔟 User Acceptance Testing (UAT)

### Real User Scenarios

**Scenario 1: Tourist Looking for Villa**

1. Open app
2. Browse villa list
3. Find interesting villa
4. View details
5. Check facilities
6. View photos & video
7. Contact owner

**Success Criteria**: User dapat menemukan dan melihat informasi villa dengan mudah

---

**Scenario 2: Villa Owner Upload**

1. Open app
2. Go to Partner tab
3. Fill form dengan data villa
4. Upload photos
5. Upload video (optional)
6. Submit
7. Verify villa appears in list

**Success Criteria**: Owner dapat upload villa < 5 menit tanpa kendala

---

## 📊 Test Report Template

```
Date: [Test Date]
Tester: [Name]
Device: [Model]
OS Version: [Android Version]
App Version: 1.0.0

Test Results:
✅ Passed: XX
❌ Failed: XX
⚠️  Warning: XX
Total: XX

Critical Issues:
- [Issue 1]
- [Issue 2]

Minor Issues:
- [Issue 1]
- [Issue 2]

Recommendations:
- [Recommendation 1]
- [Recommendation 2]
```

---

## ✅ Final Testing Checklist

Before releasing to production:

- [ ] All unit tests pass
- [ ] All integration tests pass
- [ ] Tested on min 3 different devices
- [ ] Tested on Android 6-13+
- [ ] No critical bugs
- [ ] Performance acceptable
- [ ] UI/UX polished
- [ ] Error handling robust
- [ ] Documentation complete
- [ ] Firebase rules updated (production)
- [ ] APK signed for release

---

## 🚀 Ready for Release!

Setelah semua tests pass, aplikasi ready untuk:
- Internal testing (beta)
- Public release
- Play Store submission

**Good luck with testing! 🎉**
