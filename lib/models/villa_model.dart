import 'package:cloud_firestore/cloud_firestore.dart';

class Villa {
  final String id;
  final String nama;
  final String deskripsi;
  final double harga;
  final String alamat;
  final List<String> fasilitas;
  final List<String> fotoUrls;
  final String? videoUrl;
  final String? audioUrl;
  final String? youtubeUrl;
  final int kapasitas;
  final double rating;
  final String ownerName;
  final String ownerPhone;
  final DateTime createdAt;
  final bool isActive;

  Villa({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.alamat,
    required this.fasilitas,
    required this.fotoUrls,
    this.videoUrl,
    this.audioUrl,
    this.youtubeUrl,
    required this.kapasitas,
    this.rating = 0.0,
    required this.ownerName,
    required this.ownerPhone,
    required this.createdAt,
    this.isActive = true,
  });

  // Factory constructor untuk membuat Villa dari Firestore document
  factory Villa.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    return Villa(
      id: doc.id,
      nama: data['nama'] ?? '',
      deskripsi: data['deskripsi'] ?? '',
      harga: (data['harga'] ?? 0).toDouble(),
      alamat: data['alamat'] ?? '',
      fasilitas: List<String>.from(data['fasilitas'] ?? []),
      fotoUrls: List<String>.from(data['fotoUrls'] ?? []),
      videoUrl: data['videoUrl'],
      audioUrl: data['audioUrl'],
      youtubeUrl: data['youtubeUrl'],
      kapasitas: data['kapasitas'] ?? 0,
      rating: (data['rating'] ?? 0).toDouble(),
      ownerName: data['ownerName'] ?? '',
      ownerPhone: data['ownerPhone'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isActive: data['isActive'] ?? true,
    );
  }

  // Method untuk konversi ke Map (untuk upload ke Firestore)
  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'deskripsi': deskripsi,
      'harga': harga,
      'alamat': alamat,
      'fasilitas': fasilitas,
      'fotoUrls': fotoUrls,
      'videoUrl': videoUrl,
      'audioUrl': audioUrl,
      'youtubeUrl': youtubeUrl,
      'kapasitas': kapasitas,
      'rating': rating,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
      'createdAt': Timestamp.fromDate(createdAt),
      'isActive': isActive,
    };
  }

  // CopyWith method untuk update partial
  Villa copyWith({
    String? id,
    String? nama,
    String? deskripsi,
    double? harga,
    String? alamat,
    List<String>? fasilitas,
    List<String>? fotoUrls,
    String? videoUrl,
    String? audioUrl,
    String? youtubeUrl,
    int? kapasitas,
    double? rating,
    String? ownerName,
    String? ownerPhone,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return Villa(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      deskripsi: deskripsi ?? this.deskripsi,
      harga: harga ?? this.harga,
      alamat: alamat ?? this.alamat,
      fasilitas: fasilitas ?? this.fasilitas,
      fotoUrls: fotoUrls ?? this.fotoUrls,
      videoUrl: videoUrl ?? this.videoUrl,
      audioUrl: audioUrl ?? this.audioUrl,
      youtubeUrl: youtubeUrl ?? this.youtubeUrl,
      kapasitas: kapasitas ?? this.kapasitas,
      rating: rating ?? this.rating,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }

  // Format harga ke Rupiah
  String get formattedHarga {
    return 'Rp ${harga.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}';
  }
}
