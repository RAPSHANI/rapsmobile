import 'package:flutter/material.dart';

// App Colors
class AppColors {
  static const Color primary = Color(0xFF1A5F7A);
  static const Color primaryDark = Color(0xFF14465A);
  static const Color secondary = Color(0xFF159895);
  static const Color accent = Color(0xFF57C5B6);
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFE74C3C);
  static const Color success = Color(0xFF27AE60);
  static const Color warning = Color(0xFFF39C12);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textHint = Color(0xFFB2BEC3);
}

// App Text Styles
class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.normal,
    color: AppColors.textHint,
  );
}

// App Dimensions
class AppDimensions {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXLarge = 24.0;

  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
}

// App Strings
class AppStrings {
  static const String appName = 'Dieng Villa Catalog';
  static const String tagline = 'Temukan Villa Impianmu di Dieng';
  
  // Navigation
  static const String navVilla = 'Villa';
  static const String navPartner = 'Partner';
  
  // Villa List
  static const String villaListTitle = 'Daftar Villa';
  static const String searchHint = 'Cari villa...';
  static const String filterTitle = 'Filter';
  static const String noVillaFound = 'Belum ada villa';
  
  // Villa Detail
  static const String description = 'Deskripsi';
  static const String facilities = 'Fasilitas';
  static const String media = 'Media';
  static const String audioDescription = 'Audio Deskripsi';
  static const String videoVilla = 'Video Villa';
  static const String youtubeVideo = 'Video YouTube';
  static const String orderNow = 'Pesan Sekarang';
  static const String pricePerNight = '/malam';
  
  // Partner
  static const String partnerTitle = 'Partner - Tambah Villa';
  static const String registerVilla = 'Daftarkan Villa Anda';
  static const String basicInfo = 'Informasi Dasar';
  static const String ownerInfo = 'Informasi Pemilik';
  static const String uploadPhoto = 'Pilih Foto';
  static const String uploadAudio = 'Pilih File Audio';
  static const String uploadVideo = 'Pilih File Video';
  static const String submit = 'Daftarkan Villa';
  
  // Validation Messages
  static const String requiredField = 'Field ini harus diisi';
  static const String minPhotoRequired = 'Minimal 1 foto villa harus diupload';
  
  // Success Messages
  static const String villaRegistered = 'Villa berhasil didaftarkan!';
  
  // Error Messages
  static const String errorGeneral = 'Terjadi kesalahan';
  static const String errorNetwork = 'Periksa koneksi internet Anda';
  static const String errorUpload = 'Gagal mengupload file';
}
