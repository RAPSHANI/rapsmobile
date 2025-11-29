import 'package:cloud_firestore/cloud_firestore.dart';

class Villa {
  final String id;
  final String nama;
  final String deskripsi;
  final int harga;
  final String alamat;
  final List<String> fasilitas;
  final List<String> fotoUrls;
  final String? audioUrl;
  final String? videoUrl;
  final String? youtubeUrl;
  final int kapasitas;
  final double rating;
  final String ownerName;
  final String ownerPhone;
  final DateTime createdAt;

  Villa({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.alamat,
    required this.fasilitas,
    required this.fotoUrls,
    this.audioUrl,
    this.videoUrl,
    this.youtubeUrl,
    required this.kapasitas,
    required this.rating,
    required this.ownerName,
    required this.ownerPhone,
    required this.createdAt,
  });

  // Factory constructor untuk membuat Villa dari Firestore document
  factory Villa.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    return Villa(
      id: doc.id,
      nama: data['nama'] ?? '',
      deskripsi: data['deskripsi'] ?? '',
      harga: data['harga'] ?? 0,
      alamat: data['alamat'] ?? '',
      fasilitas: List<String>.from(data['fasilitas'] ?? []),
      fotoUrls: List<String>.from(data['fotoUrls'] ?? []),
      audioUrl: data['audioUrl'],
      videoUrl: data['videoUrl'],
      youtubeUrl: data['youtubeUrl'],
      kapasitas: data['kapasitas'] ?? 0,
      rating: (data['rating'] ?? 0).toDouble(),
      ownerName: data['ownerName'] ?? '',
      ownerPhone: data['ownerPhone'] ?? '',
      createdAt: data['createdAt'] != null 
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  // Convert Villa ke Map untuk disimpan ke Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'nama': nama,
      'deskripsi': deskripsi,
      'harga': harga,
      'alamat': alamat,
      'fasilitas': fasilitas,
      'fotoUrls': fotoUrls,
      'audioUrl': audioUrl,
      'videoUrl': videoUrl,
      'youtubeUrl': youtubeUrl,
      'kapasitas': kapasitas,
      'rating': rating,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  // Format harga ke Rupiah
  String get formattedHarga {
    final formatter = harga.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
    return 'Rp $formatter';
  }

  // Mendapatkan foto utama (foto pertama)
  String get fotoUtama {
    if (fotoUrls.isNotEmpty) {
      return fotoUrls.first;
    }
    return 'https://via.placeholder.com/400x300?text=No+Image';
  }
}
